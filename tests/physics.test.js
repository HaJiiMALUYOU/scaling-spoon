import test from 'node:test';
import assert from 'node:assert/strict';
import { stepPlayer, moveCamera, PLAYER } from '../src/physics.js';

const floorWorld={width:800,height:600,solids:[{x:0,y:500,w:800,h:100}],platforms:[]};
function actor(x,y,extra={}){return{x,y,w:PLAYER.width,h:PLAYER.height,vx:0,vy:0,onGround:false,coyote:0,jumpBuffer:0,...extra};}

test('player lands on floor and does not sink through it',()=>{
  let p=actor(100,420);for(let i=0;i<120;i++)p=stepPlayer(p,{axis:0,jumpPressed:false},floorWorld,1/120);
  assert.equal(p.onGround,true);assert.equal(p.y+p.h,500);assert.equal(p.vy,0);
});
test('jump buffer and coyote time allow a deliberate jump',()=>{
  let p=stepPlayer(actor(100,442,{onGround:true,coyote:.1}),{axis:0,jumpPressed:true},floorWorld,1/120);
  assert.ok(p.vy<0);assert.equal(p.onGround,false);
});
test('player can walk completely underneath a one-way stair tread',()=>{
  const w={width:500,height:600,solids:[{x:0,y:500,w:500,h:100}],platforms:[{x:180,y:400,w:100,h:12}]};
  let p=actor(130,412);for(let i=0;i<100;i++)p=stepPlayer(p,{axis:1,jumpPressed:false},w,1/120);
  assert.ok(p.x>280);assert.equal(p.y+p.h,500);
});
test('player can jump from lower floor onto a stair tread',()=>{
  const w={width:500,height:600,solids:[{x:0,y:500,w:500,h:100}],platforms:[{x:180,y:400,w:100,h:12}]};
  let p=actor(130,442,{onGround:true,coyote:.1});
  for(let i=0;i<30;i++)p=stepPlayer(p,{axis:1,jumpPressed:i===0},w,1/120);
  for(let i=0;i<45;i++)p=stepPlayer(p,{axis:0,jumpPressed:false},w,1/120);
  assert.equal(p.onGround,true);assert.equal(p.y+p.h,400);
});
test('camera remains within world bounds',()=>{
  const c=moveCamera({x:0,y:0},{x:2500,y:1400,w:34,h:58},2560,1440,1280,720,1/60);
  assert.ok(c.x>=0&&c.x<=1280);assert.ok(c.y>=0&&c.y<=720);
});
test('player cannot move beyond horizontal world boundary',()=>{
  let p=actor(760,442,{onGround:true,coyote:.1});for(let i=0;i<30;i++)p=stepPlayer(p,{axis:1,jumpPressed:false},floorWorld,1/60);
  assert.equal(p.x,800-PLAYER.width);
});