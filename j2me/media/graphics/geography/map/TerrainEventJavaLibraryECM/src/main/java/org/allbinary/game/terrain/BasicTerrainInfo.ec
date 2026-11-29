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
// package org.allbinary.game.terrain
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AngleFactory"
import "MathAngle"

public class BasicTerrainInfo : JObject
{
public:
   MathAngle angle;
   BasicTerrainInfo jinit_BasicTerrainInfo_1(MathAngle angle)
   {
      jinit_JObject_0();
      {
        this.angle = angle;
      }
      return this;
   }
   virtual MathAngle getAngle()
   {
        return this.angle;
   }
   virtual void setAngle(MathAngle angle)
   {
        this.angle = angle;
   }
};

BasicTerrainInfo BasicTerrainInfo_NULL_BASIC_TERRAIN_INFO;

void BasicTerrainInfo_jclinit()
{
   static bool jdone = false;
      AngleFactory jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = AngleFactory_getInstance();
    
   BasicTerrainInfo_NULL_BASIC_TERRAIN_INFO = (BasicTerrainInfo { }).jinit_BasicTerrainInfo_1(jtemp1.NOT_ANGLE);
}


