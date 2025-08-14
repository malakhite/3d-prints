watch_charger = 27.7;
watch_charger_thickness = 6;
phone_charger = 56;
phone_charger_thickness = 6;
phone_width = 83;
watch_width = 38.3;
wire_gap = 6;
spacing = 10;
sidewall_thickness = 2;
support_length = watch_charger + phone_charger + spacing + sidewall_thickness * 4;
support_width = 25;

translate([ phone_width / 2 + watch_width / 2 + spacing, 0, 0 ]) union()
{
    linear_extrude(sidewall_thickness) circle(watch_charger / 2 + sidewall_thickness);
    translate([ 0, 0, sidewall_thickness ]) linear_extrude(watch_charger_thickness) difference()
    {
        circle(watch_charger / 2 + sidewall_thickness);
        circle(watch_charger / 2);
    }
}

translate([ 0, 0, 0 ]) union()
{
    linear_extrude(sidewall_thickness) circle(phone_charger / 2 + sidewall_thickness);
    translate([ 0, 0, sidewall_thickness ]) linear_extrude(phone_charger_thickness) difference()
    {
        circle(phone_charger / 2 + sidewall_thickness);
        circle(phone_charger / 2);
    }
}

translate([ support_length / 2 - watch_charger, 0, 0 ]) square([ support_length, support_width ], center = true);