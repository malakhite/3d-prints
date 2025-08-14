include <Round-Anything/polyround.scad>

$fs = 0.1;

squareX = 50;
squareY = 25;
cornerRadius = 3.5;
plugSize = 16.5;
screwHole = 3.5;
mountingScrewHole = 5;
plateHeight = 3;
inset = 1.75;
screwHead = 6;

plateLength = 50;

screwHoleOffset = screwHole / 2 + inset;

supportHeight = mountingScrewHole * 2;
supportWidth = squareY + mountingScrewHole * 4;

union()
{
    difference()
    {
        linear_extrude(height = plateHeight) difference()
        {
            polygon(
                polyRound(mirrorPoints([ [ 0, squareY / 2, 0 ], [ squareX, squareY / 2, cornerRadius ] ], 0, [ 0, 0 ])),
                0.1);
            translate([ squareX - squareY / 2, 0 ]) circle(plugSize / 2);
            translate([ squareX - squareY + screwHoleOffset, squareY / 2 - screwHoleOffset ]) circle(screwHole / 2);
            translate([ squareX - squareY + screwHoleOffset, -squareY / 2 + screwHoleOffset ]) circle(screwHole / 2);
            translate([ squareX - screwHoleOffset, squareY / 2 - screwHoleOffset ]) circle(screwHole / 2);
            translate([ squareX - screwHoleOffset, -squareY / 2 + screwHoleOffset ]) circle(screwHole / 2);
        }

        linear_extrude(plateHeight / 2)
        {
            translate([ squareX - squareY + screwHoleOffset, squareY / 2 - screwHoleOffset ]) circle(screwHead / 2);
            translate([ squareX - squareY + screwHoleOffset, -squareY / 2 + screwHoleOffset ]) circle(screwHead / 2);
            translate([ squareX - screwHoleOffset, squareY / 2 - screwHoleOffset ]) circle(screwHead / 2);
            translate([ squareX - screwHoleOffset, -squareY / 2 + screwHoleOffset ]) circle(screwHead / 2);
        }
    }

    translate([ 0, 0, plateHeight ]) rotate([ 0, 90, 0 ]) linear_extrude(height = plateHeight) difference()
    {
        union()
        {
            polygon(polyRound(mirrorPoints(
                        [
                            [ 0, (squareY + mountingScrewHole * 4) / 2, mountingScrewHole / 2 ],
                            [ squareX + plateHeight, (squareY + mountingScrewHole * 4) / 2, mountingScrewHole / 2 ]
                        ],
                        0, [ 0, 0 ])),
                    0.1);
            // difference()
            // {
            //     polygon(polyRound(mirrorPoints(
            //                 [
            //                     [ 0, supportWidth / 2, supportHeight / 2 ],
            //                     [ supportHeight, supportWidth / 2, supportHeight / 2 ]
            //                 ],
            //                 0, [ 0, 0 ])),
            //             0.1);
            //     translate([ supportHeight / 2, supportWidth / 2 - mountingScrewHole ]) circle(mountingScrewHole / 2);
            //     translate([ supportHeight / 2, -(supportWidth / 2 - mountingScrewHole) ]) circle(mountingScrewHole /
            //     2);
            // }
            // translate([ squareX + plateHeight - supportHeight, 0, 0 ]) difference()
            // {
            //     polygon(polyRound(mirrorPoints(
            //                 [
            //                     [ 0, supportWidth / 2, supportHeight / 2 ],
            //                     [ supportHeight, supportWidth / 2, supportHeight / 2 ]
            //                 ],
            //                 0, [ 0, 0 ])),
            //             0.1);
            //     translate([ supportHeight / 2, supportWidth / 2 - mountingScrewHole ]) circle(mountingScrewHole / 2);
            //     translate([ supportHeight / 2, -(supportWidth / 2 - mountingScrewHole) ]) circle(mountingScrewHole /
            //     2);
            // }
        }
        translate([ supportHeight / 2, supportWidth / 2 - mountingScrewHole ]) circle(mountingScrewHole / 2);
        translate([ supportHeight / 2, -(supportWidth / 2 - mountingScrewHole) ]) circle(mountingScrewHole / 2);
        translate([ squareX + plateHeight - supportHeight, 0, 0 ])
        {
            translate([ supportHeight / 2, supportWidth / 2 - mountingScrewHole ]) circle(mountingScrewHole / 2);
            translate([ supportHeight / 2, -(supportWidth / 2 - mountingScrewHole) ]) circle(mountingScrewHole / 2);
        }
    }

    translate([ plateHeight - 1, -plateHeight / 2, 1 ]) rotate([ -90, 0, 0 ]) linear_extrude(height = plateHeight)
        polygon([ [ 0, 0 ], [ squareY + 1, 0 ], [ 0, squareX + 1 ] ]);
}