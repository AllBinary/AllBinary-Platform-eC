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
// package org.allbinary.game.ag.ai
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BoundsVisitorInterface"
import "LogUtil"
import "VelocityInterface"
import "LayerInterface"
import "VelocityInterfaceCompositeInterface"

public class ReverseVelocityBoundsVisitor : JObject
{
public:
   LogUtil logUtil;
   JObject velocityInterface;
   JObject layerInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BoundsVisitorInterface") || JObject::jimplements(jname);
   }

   void jfields_ReverseVelocityBoundsVisitor()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ReverseVelocityBoundsVisitor jinit_ReverseVelocityBoundsVisitor_1(JObject layerInterface)
   {
      jinit_JObject_0();
      jfields_ReverseVelocityBoundsVisitor();
      {
        JObject velocityInterfaceCompositeInterface;
        this.layerInterface = layerInterface;
        velocityInterfaceCompositeInterface = ((JObject)(layerInterface));
        this.velocityInterface = ((JObject)(((BasicVelocityProperties)((void * (*)(void *))JR_method(velocityInterfaceCompositeInterface, "getVelocityProperties"))(velocityInterfaceCompositeInterface))));
      }
      return this;
   }
   virtual int getX()
   {
        return ((int (*)(void *))JR_method(this.layerInterface, "getXP"))(this.layerInterface);
   }
   virtual int getY()
   {
        return ((int (*)(void *))JR_method(this.layerInterface, "getYP"))(this.layerInterface);
   }
   virtual void minX()
   {
      BasicDecimal jtemp1;
      BasicDecimal jtemp2;
        jtemp1 = ((BasicDecimal)((void * (*)(void *))JR_method(this.velocityInterface, "getVelocityXBasicDecimalP"))(this.velocityInterface));
        if (jtemp1.getUnscaled() < 0LL) {
            jtemp2 = ((BasicDecimal)((void * (*)(void *))JR_method(this.velocityInterface, "getVelocityXBasicDecimalP"))(this.velocityInterface));
        jtemp2.multiplyint(-1);
        }
   }
   virtual void maxX()
   {
      BasicDecimal jtemp3;
      BasicDecimal jtemp4;
        jtemp3 = ((BasicDecimal)((void * (*)(void *))JR_method(this.velocityInterface, "getVelocityXBasicDecimalP"))(this.velocityInterface));
        if (jtemp3.getUnscaled() > 0LL) {
            jtemp4 = ((BasicDecimal)((void * (*)(void *))JR_method(this.velocityInterface, "getVelocityXBasicDecimalP"))(this.velocityInterface));
        jtemp4.multiplyint(-1);
        }
   }
   virtual void minY()
   {
      BasicDecimal jtemp5;
      BasicDecimal jtemp6;
        jtemp5 = ((BasicDecimal)((void * (*)(void *))JR_method(this.velocityInterface, "getVelocityYBasicDecimalP"))(this.velocityInterface));
        if (jtemp5.getUnscaled() < 0LL) {
            jtemp6 = ((BasicDecimal)((void * (*)(void *))JR_method(this.velocityInterface, "getVelocityYBasicDecimalP"))(this.velocityInterface));
        jtemp6.multiplyint(-1);
        }
   }
   virtual void maxY()
   {
      BasicDecimal jtemp7;
      BasicDecimal jtemp8;
        jtemp7 = ((BasicDecimal)((void * (*)(void *))JR_method(this.velocityInterface, "getVelocityYBasicDecimalP"))(this.velocityInterface));
        if (jtemp7.getUnscaled() > 0LL) {
            jtemp8 = ((BasicDecimal)((void * (*)(void *))JR_method(this.velocityInterface, "getVelocityYBasicDecimalP"))(this.velocityInterface));
        jtemp8.multiplyint(-1);
        }
   }
};


void ReverseVelocityBoundsVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


