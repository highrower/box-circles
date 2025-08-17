using Godot;
using System;
using System.Globalization;

public partial class HealthLabel : Label
{
    public override void _Ready()
    {
        var fighter = GetParent<Fighter>();
        if (fighter == null)
            return;
        fighter.Connect("HealthChanged", new Callable(this, nameof(OnHealthChanged))); 
        Text = $"{fighter.maxHealth}";
    }

    private void OnHealthChanged(float oldHealth, float newHealth) =>
        Text = $"{newHealth}";
}
