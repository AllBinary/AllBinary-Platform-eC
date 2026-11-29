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
// package org.allbinary.game.ag.layer.pickup.points
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryLayerFactoryInterface"
import "PointsLayer"
import "AllBinaryLayer"

public class PointsLayerFactory : JObject
{
public:
   int points;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AllBinaryLayerFactoryInterface") || JObject::jimplements(jname);
   }
   PointsLayerFactory jinit_PointsLayerFactory_1(int points)
   {
      jinit_JObject_0();
      {
        this.points = points;
      }
      return this;
   }
   virtual AllBinaryLayer getInstance()
   {
        return (PointsLayer { }).jinit_PointsLayer_1(this.points);
   }
};


void PointsLayerFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


