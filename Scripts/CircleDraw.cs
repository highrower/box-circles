using Godot;

public partial class CircleDraw : Node2D
{
    [Export]
    public float Radius { get; set; } = 64.0f;
    [Export]
    public Color FillColor { get; set; } = new Color(1, 0, 0);

    public override void _Draw()
    {
        DrawCircle(Vector2.Zero, Radius, Colors.Black);
        DrawCircle(Vector2.Zero, Radius - 4, FillColor);
    }
}