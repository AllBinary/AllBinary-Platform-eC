/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.view
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ViewPositionBase"
import "AllBinaryLayer"

public class ViewPosition : ViewPositionBase
{
public:
   AllBinaryLayer allbinaryLayer;

   void jfields_ViewPosition()
   {
    this.allbinaryLayer = (AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER);
   }
   ViewPosition jinit_ViewPosition_3(int x, int y, int z)
   {
      {
        jinit_ViewPositionBase_3(x, y, z);
        jfields_ViewPosition();
      }
      return this;
   }
   virtual int getX()
   {
        return this.allbinaryLayer.getXP();
   }
   virtual int getY()
   {
        return this.allbinaryLayer.getYP();
   }
   virtual int getZ()
   {
        return this.allbinaryLayer.getZP();
   }
   virtual int getX2()
   {
        return this.getX() + this.allbinaryLayer.getWidth();
   }
   virtual int getY2()
   {
        return this.getY() + this.allbinaryLayer.getHeight();
   }
   virtual int getZ2()
   {
        return ((int) (((int64) this.getZ()) + this.allbinaryLayer.getDepth()));
   }
   virtual void setAllbinaryLayer(JObject allbinaryLayer)
   {
        this.allbinaryLayer = ((AllBinaryLayer)(allbinaryLayer));
   }
};


void ViewPosition_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

ViewPosition ViewPosition_getInstanceD()
{
        return (ViewPosition { }).jinit_ViewPosition_3(0, 0, 0);
}


