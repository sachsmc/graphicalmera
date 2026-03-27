/* DAGitty - a browser-based software for causal modelling and analysis
   Copyright (C) 2010, 2017, 2022 Johannes Textor

   This program is free software; you can redistribute it and/or
   modify it under the terms of the GNU General Public License
   as published by the Free Software Foundation; either version 2
   of the License, or (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program; if not, write to the Free Software
   Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301, USA. */


// if the module has no dependencies, the above pattern can be simplified to
(function (root, factory) {
	if (typeof module === 'object' && module.exports) {
        // Node. Does not work with strict CommonJS, but
        // only CommonJS-like environments that support module.exports,
        // like Node.
        module.exports = factory();
    } else {
        // Browser globals (root is window)
        root.examples = factory();
  }
}(typeof self !== 'undefined' ? self : this, function () {
	return [ 
{
	d : `bb="0,0,1,1"
U [latent,pos="0.322,0.330"]
X [pos="0.264,0.678"]
Y [pos="0.366,0.701"]
Z [pos="0.167,0.649"]
U -> X
U -> Y
X -> Y
Z -> X`,

	l: "The instrumental variable graph"
},
{
  d : `bb="0,0,1,1"
A [2,pos="0.255,0.787"]
B [2,pos="0.391,0.803"]
U [latent,2,pos="0.320,0.629"]
X [2,pos="0.379,0.397"]
Y [2,pos="0.260,0.379"]
U -> A
U -> B
X -> B
Y -> A`,
l: "The Bell scenario"
},
{
  d: `bb="0,0,1,1"
u1 [latent,2,pos="0.384,0.244"]
u2 [latent,2,pos="0.613,0.275"]
v1 [2,pos="0.145,0.662"]
v2 [2,pos="0.292,0.670"]
v3 [2,pos="0.440,0.694"]
v4 [2,pos="0.546,0.719"]
v5 [2,pos="0.704,0.722"]
u1 -> v2
u1 -> v3
u2 -> v4
u2 -> v5
v1 -> v2
v2 -> v3
v3 -> v4
v4 -> v5`, 
l: "Sequential IVs"
},

{ 
  d: `bb="0,0,1,1"
u1 [latent,2,pos="0.384,0.244"]
u2 [latent,2,pos="0.613,0.275"]
v2 [2,pos="0.292,0.670"]
v3 [2,pos="0.440,0.694"]
v4 [2,pos="0.546,0.719"]
v5 [2,pos="0.704,0.722"]
u1 -> v2
u1 -> v4
u2 -> v3
u2 -> v5
v2 -> v3
v3 -> v4
v4 -> v5`, 
l: "Nested districts"
},

{
   d: `I [2,pos="0.423,0.755"]
X [2,pos="-1.193,1.639"]
Y [2,pos="1.053,1.639"]
Z [latent,2,pos="-0.132,-0.374"]
I -> Y
X -> I
X -> Y
Z -> I
Z -> X`,
   l: "Small model with mediator"
},



{
	d: `A [latent,2,pos="-2.200,-1.520"]
B [latent,2,pos="1.400,-1.460"]
D [2,pos="1.400,1.621"]
E [2,pos="-2.200,1.597"]
Z [2,pos="-0.300,-0.082"]
A -> E
A -> Z
B -> D
B -> Z
E -> D
Z -> D
Z -> E`,
    l: "Extended confounding triangle (nonlinear)"
}


]; 

}));
