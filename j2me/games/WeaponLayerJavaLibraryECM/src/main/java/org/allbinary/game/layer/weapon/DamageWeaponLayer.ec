/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer.weapon
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "WeaponLayer"
import "CollidableDamageWeaponBehavior"
import "RemoteInfo"
import "Movement"
import "Animation"
import "Rectangle"
import "ViewPositionBase"

public class DamageWeaponLayer : WeaponLayer
{
public:
   DamageWeaponLayer jinit_DamageWeaponLayer_11(JString name, RemoteInfo remoteInfo, Movement movement, Animation animationInterface, Animation destroyedAnimationInterface, Rectangle rectangle, ViewPositionBase viewPosition, JString username, int actorSessionId, int id, int multiPlayerType)
   {
      {
        jinit_WeaponLayer_8(name, remoteInfo, multiPlayerType, movement, animationInterface, destroyedAnimationInterface, rectangle, viewPosition);
        this.setCollidableInferface((CollidableDamageWeaponBehavior { }).jinit_CollidableDamageWeaponBehavior_1(true));
      }
      return this;
   }
};


void DamageWeaponLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


