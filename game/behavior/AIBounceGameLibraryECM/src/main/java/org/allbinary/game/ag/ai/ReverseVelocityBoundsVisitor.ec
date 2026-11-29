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
        
        if (((BasicDecimal)((void * (*)(void *))JR_method(this.velocityInterface, "getVelocityXBasicDecimalP"))(this.velocityInterface)).getUnscaled() < 0LL) {
            
        ((BasicDecimal)((void * (*)(void *))JR_method(this.velocityInterface, "getVelocityXBasicDecimalP"))(this.velocityInterface)).multiplyint(-1);
        }
   }
   virtual void maxX()
   {
        
        if (((BasicDecimal)((void * (*)(void *))JR_method(this.velocityInterface, "getVelocityXBasicDecimalP"))(this.velocityInterface)).getUnscaled() > 0LL) {
            
        ((BasicDecimal)((void * (*)(void *))JR_method(this.velocityInterface, "getVelocityXBasicDecimalP"))(this.velocityInterface)).multiplyint(-1);
        }
   }
   virtual void minY()
   {
        
        if (((BasicDecimal)((void * (*)(void *))JR_method(this.velocityInterface, "getVelocityYBasicDecimalP"))(this.velocityInterface)).getUnscaled() < 0LL) {
            
        ((BasicDecimal)((void * (*)(void *))JR_method(this.velocityInterface, "getVelocityYBasicDecimalP"))(this.velocityInterface)).multiplyint(-1);
        }
   }
   virtual void maxY()
   {
        
        if (((BasicDecimal)((void * (*)(void *))JR_method(this.velocityInterface, "getVelocityYBasicDecimalP"))(this.velocityInterface)).getUnscaled() > 0LL) {
            
        ((BasicDecimal)((void * (*)(void *))JR_method(this.velocityInterface, "getVelocityYBasicDecimalP"))(this.velocityInterface)).multiplyint(-1);
        }
   }
};


void ReverseVelocityBoundsVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


