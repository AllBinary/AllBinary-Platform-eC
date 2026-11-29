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

public class DistanceUtil : JObject
{
public:
   MathUtil mathUtil;

   void jfields_DistanceUtil()
   {
    this.mathUtil = MathUtil_getInstance();
   }

   DistanceUtil jinit_DistanceUtil_0()
   {
      jinit_JObject_0();
      jfields_DistanceUtil();
      return this;
   }
   virtual int getDistance(int x1, int y1, int x2, int y2)
   {
        int dx;
        int dy;
        dx = x1 - x2;
        dy = y1 - y2;
        return this.mathUtil.sqrt((dx * dx) + (dy * dy));
   }
};

DistanceUtil DistanceUtil_instance;

void DistanceUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DistanceUtil_instance = (DistanceUtil { }).jinit_DistanceUtil_0();
}

DistanceUtil DistanceUtil_getInstance()
{
        return (DistanceUtil_jclinit(), DistanceUtil_instance);
}


