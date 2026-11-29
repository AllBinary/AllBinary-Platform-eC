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
import "AllBinaryLayerCircularPool"
import "WeaponLayer"
import "AllBinaryLayer"
import "WeaponProperties"
import "ScoreableInterface"

public class WeaponLayerCircularPool : AllBinaryLayerCircularPool
{
public:
   WeaponLayerCircularPool jinit_WeaponLayerCircularPool_0()
   {
      jinit_AllBinaryLayerCircularPool_0();
      {
      }
      return this;
   }
   virtual WeaponLayer getInstanceWeaponLayer(AllBinaryLayer sourceLayerInterface, int x, int y, int z, int angle, int otherAngle, WeaponProperties weaponProperties, JObject scoreable)
   {
        WeaponLayer weaponLayer;
        weaponLayer = ((WeaponLayer)(AllBinaryLayerCircularPool::getNextInstance()));
        weaponLayer.initXYZ(x, y, z);
        weaponLayer.init(sourceLayerInterface, angle, otherAngle, weaponProperties, scoreable);
        return weaponLayer;
   }
};


void WeaponLayerCircularPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


