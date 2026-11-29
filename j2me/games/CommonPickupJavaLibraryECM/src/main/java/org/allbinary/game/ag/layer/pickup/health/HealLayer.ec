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
// package org.allbinary.game.ag.layer.pickup.health
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryLayer"
import "HealthVisitorInterface"
import "StringUtil"
import "Rectangle"
import "PointFactory"
import "ViewPosition"
import "Graphics"
import "HealthInterface"

public class HealLayer : AllBinaryLayer
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HealthVisitorInterface") || AllBinaryLayer::jimplements(jname);
   }
   HealLayer jinit_HealLayer_0()
   {
      StringUtil jtemp1;
      PointFactory jtemp2;
      {
        jtemp2 = PointFactory_getInstance();
        jtemp1 = StringUtil_getInstance();
        jinit_AllBinaryLayer_3(jtemp1.EMPTY_STRING, (Rectangle { }).jinit_Rectangle_3(jtemp2.ZERO_ZERO, 0, 0), ViewPosition_getInstanceD());
      }
      return this;
   }
   virtual void paint(Graphics graphics)
   {
   }
   virtual void visit(JObject healthInterface)
   {
        if (((bool (*)(void *))JR_method(healthInterface, "isAlive"))(healthInterface)) {
            ((void (*)(void *))JR_method(healthInterface, "healMax"))(healthInterface);
        } else {
            this.logUtil.putF(JR_lit("Heal attempt on dead: Does not currently occur"), this, JR_lit("visit"));
        }
   }
};


void HealLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


