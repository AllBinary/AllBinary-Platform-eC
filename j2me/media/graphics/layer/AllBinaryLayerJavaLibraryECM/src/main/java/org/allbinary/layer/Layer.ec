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
// package org.allbinary.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "SmallIntegerSingletonFactory"
import "CommonStrings"
import "CanvasStrings"
import "Graphics"
import "StringMaker"

public class Layer : JObject
{
public:
   LogUtil logUtil;
   int x;
   int y;
   int z;
   int width;
   int height;
   bool visible;

   void jfields_Layer()
   {
    this.logUtil = LogUtil_getInstance();
    this.z = 3;
    this.visible = true;
   }
   Layer jinit_Layer_2(int width, int height)
   {
      jinit_JObject_0();
      jfields_Layer();
      {
        this.setLayerWidth(width);
        this.setLayerHeight(height);
      }
      return this;
   }
   virtual void setPosition(int x, int y, int z)
   {
        this.x = x;
        this.y = y;
        this.z = z;
   }
   virtual void moveDXY(int dx, int dy)
   {
        this.x += dx;
        this.y += dy;
   }
   virtual void moveDXYZ(int dx, int dy, int dz)
   {
        this.x += dx;
        this.y += dy;
        this.z += dz;
   }
   virtual int getXP()
   {
        return this.x;
   }
   virtual int getYP()
   {
        return this.y;
   }
   virtual int getZP()
   {
        return this.z;
   }
   virtual int getWidth()
   {
        return this.width;
   }
   virtual int getHeight()
   {
        return this.height;
   }
   virtual int64 getDepth()
   {
        return 0LL;
   }
   virtual void setVisible(bool visible)
   {
        this.visible = visible;
   }
   virtual bool isVisible()
   {
        return this.visible;
   }
   virtual void paint(Graphics graphics)
   {
        CommonStrings commonStrings;
        CanvasStrings canvasStrings;
        commonStrings = CommonStrings_getInstance();
        canvasStrings = CanvasStrings_getInstance();
        this.logUtil.putF(commonStrings.NOT_IMPLEMENTED, this, canvasStrings.PAINT);
   }
   virtual void setLayerWidth(int width)
   {
        if (width < 0) {
            JR_throw((IllegalArgumentException { }).jinit_IllegalArgumentException_0());
        }
        this.width = width;
   }
   virtual void setLayerHeight(int height)
   {
        if (height < 0) {
            JR_throw((IllegalArgumentException { }).jinit_IllegalArgumentException_0());
        }
        this.height = height;
   }
   virtual void toStringAppend(StringMaker stringBuffer)
   {
   }
};

Integer Layer_ID;

void Layer_jclinit()
{
   static bool jdone = false;
      SmallIntegerSingletonFactory jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = SmallIntegerSingletonFactory_getInstance();
    
   Layer_ID = jtemp1.getAt(0);
}


