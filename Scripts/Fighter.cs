using Godot;
using System;
using System.Threading.Tasks;

public partial class Fighter : CharacterBody2D
{
    [Signal] public delegate void HealthChanged(float oldHealth, float newHealth);

    [Export] public PackedScene weaponScene = ResourceLoader.Load<PackedScene>("res://Weapons/sword.tscn");
    [Export] public float baseSpeed = 1000.0f;
    [Export] public float maxHealth = 20.0f;

    private float _currentSpeed;
    private float _health;
    private Weapon _weapon;
    private CircleDraw _circleDraw;
    
    public override void _Ready()
    {
        // setup weapon ()
        _currentSpeed = baseSpeed;
        _health = maxHealth;
        Velocity = Vector2.FromAngle(Random.Shared.NextSingle() * Mathf.Tau) * _currentSpeed;
    }

    public override void _PhysicsProcess(double delta)
    {
        _currentSpeed = Mathf.Lerp(_currentSpeed, baseSpeed, (float)delta);
        Velocity = Velocity.Normalized() * _currentSpeed;
        var collision = MoveAndCollide(Velocity * (float)delta);
        if (collision != null)
            HandleCollision(collision);
    }

    private void SetupWeapon()
    {
        _weapon = weaponScene.Instantiate<Weapon>();
        _weapon.HitFighter += OnWeaponHitFighter;
        
        var hitbox = _weapon.GetNode<CollisionShape2D>("Hitbox");
        var ballShape = GetNode<CollisionShape2D>("BallShape");
        if (ballShape.Shape is CircleShape2D circle)
            hitbox.Position = new Vector2(hitbox.Position.X, hitbox.Position.Y - circle.Radius);
        AddChild(_weapon);
    }

    private void HandleCollision(KinematicCollision2D collision)
    {
        var normal  = collision.GetNormal();
        var remainder = collision.GetRemainder();
        
        if (collision.GetCollider() is PhysicsBody2D collider && collider.IsInGroup("fighters"))
            _currentSpeed += 200.0f;
        
        Velocity = Velocity.Bounce(normal);
        var reflected = remainder.Bounce(normal);
        MoveAndCollide(reflected);
    }

    private async Task Freeze(float timeScale = 0.05f, float duration = 1.0f)
    {
        Engine.TimeScale = timeScale;
        var timer = GetTree().CreateTimer(duration * timeScale);
        await ToSignal(timer, "timeout");
        Engine.TimeScale = 1.0f;
    }

    private async Task Die()
    {
        Visible = false;
        SetPhysicsProcess(false);
        SetProcess(false);
        SetCollisionLayerValue(2, false);
        SetCollisionMaskValue(2, false);
        SetCollisionMaskValue(1, false);
        
        var damagedSound = GetNode<AudioStreamPlayer>("DamagedSound");
        await ToSignal(damagedSound, "finished");
        
        QueueFree();
    }

    public async Task TakeDamage(float amount)
    {
        var oldHealth = _health;
        _health -= amount;
        EmitSignal("HealthChanged", oldHealth, _health);
        GetNode<AudioStreamPlayer>("DamagedSound").Play();
        
        if (_health <= 0)
            await Die();
    }

    public void SetColor(Color color) =>
        _circleDraw.FillColor = color;
    
    public Color GetColor() =>
        _circleDraw.FillColor; 

    private async Task OnWeaponHitFighter(Fighter fighter, float damage)
    {
        if (fighter == this)
            return;
        await fighter.TakeDamage(damage);
        _weapon.ScalePower();
        await Freeze();
    }
}
