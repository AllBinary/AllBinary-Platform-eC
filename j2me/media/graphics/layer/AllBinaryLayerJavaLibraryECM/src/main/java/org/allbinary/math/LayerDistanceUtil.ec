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
// package org.allbinary.math
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MathUtil"
import "AllBinaryLayer"
import "GPoint"

public class LayerDistanceUtil : JObject
{
public:
   MathUtil mathUtil;

   void jfields_LayerDistanceUtil()
   {
    this.mathUtil = MathUtil_getInstance();
   }

   LayerDistanceUtil jinit_LayerDistanceUtil_0()
   {
      jinit_JObject_0();
      jfields_LayerDistanceUtil();
      return this;
   }
   virtual int getDistance(AllBinaryLayer layerInterface, AllBinaryLayer layerInterface2)
   {
        int dx;
        int dy;
        dx = (layerInterface.getXP() + layerInterface.getHalfWidth()) - (layerInterface2.getXP() + layerInterface2.getHalfWidth());
        dy = (layerInterface.getYP() + layerInterface.getHalfHeight()) - (layerInterface2.getYP() + layerInterface2.getHalfHeight());
        return this.mathUtil.sqrt((dx * dx) + (dy * dy));
   }
   virtual int getDistance3D(AllBinaryLayer layerInterface, AllBinaryLayer layerInterface2)
   {
        int dx;
        int dy;
        int dz;
        dx = (layerInterface.getXP() + layerInterface.getHalfWidth()) - (layerInterface2.getXP() + layerInterface2.getHalfWidth());
        dy = (layerInterface.getYP() + layerInterface.getHalfHeight()) - (layerInterface2.getYP() + layerInterface2.getHalfHeight());
        dz = (layerInterface.getZP() + layerInterface.getHalfDepth()) - (layerInterface2.getZP() + layerInterface2.getHalfDepth());
        return this.mathUtil.sqrt((dx * dx) + (dy * dy) + (dz * dz));
   }
   virtual int getDistanceAt(AllBinaryLayer layerInterface, GPoint point)
   {
        int dx;
        int dy;
        dx = layerInterface.getXP() - point.getX();
        dy = layerInterface.getYP() - point.getY();
        return this.mathUtil.sqrt((dx * dx) + (dy * dy));
   }
};

LayerDistanceUtil LayerDistanceUtil_instance;

void LayerDistanceUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LayerDistanceUtil_instance = (LayerDistanceUtil { }).jinit_LayerDistanceUtil_0();
}

LayerDistanceUtil LayerDistanceUtil_getInstance()
{
        return (LayerDistanceUtil_jclinit(), LayerDistanceUtil_instance);
}


