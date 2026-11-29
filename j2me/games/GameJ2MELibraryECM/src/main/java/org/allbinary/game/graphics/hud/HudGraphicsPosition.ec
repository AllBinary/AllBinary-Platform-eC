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
// package org.allbinary.game.graphics.hud
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PointFactory"
import "GPoint"

public class HudGraphicsPosition : JObject
{
public:
   int anchor;
   GPoint point;

   void jfields_HudGraphicsPosition()
   {
      PointFactory jtemp2;
    jtemp2 = PointFactory_getInstance();
    this.point = jtemp2.ZERO_ZERO;
   }
   HudGraphicsPosition jinit_HudGraphicsPosition_2(GPoint point, int anchor)
   {
      jinit_JObject_0();
      jfields_HudGraphicsPosition();
      {
        this.setAnchor(anchor);
        this.setPoint(point);
      }
      return this;
   }
   virtual int getAnchor()
   {
        return this.anchor;
   }
   void setAnchor(int anchor)
   {
        this.anchor = anchor;
   }
   virtual GPoint getPoint()
   {
        return this.point;
   }
   virtual void setPoint(GPoint point)
   {
        this.point = point;
   }
};

HudGraphicsPosition HudGraphicsPosition_NULL_HUD_GRAPHICS_POSITION;

void HudGraphicsPosition_jclinit()
{
   static bool jdone = false;
      PointFactory jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = PointFactory_getInstance();
    
   HudGraphicsPosition_NULL_HUD_GRAPHICS_POSITION = (HudGraphicsPosition { }).jinit_HudGraphicsPosition_2(jtemp1.ZERO_ZERO, 9);
}


