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
// package org.allbinary.game.health
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Paintable"
import "HealthListenerInterface"
import "HealthBarAnimation"
import "HealthInterface"
import "AllBinaryLayer"
import "Health"
import "Graphics"

public class HealthBar : Paintable
{
public:
   HealthBarAnimation animationInterface;
   JObject healthInterface;
   AllBinaryLayer allbinaryLayer;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HealthListenerInterface") || Paintable::jimplements(jname);
   }
   HealthBar jinit_HealthBar_4(AllBinaryLayer layerInterface, Health healthInterface, HealthBarAnimation animationInterface, int direction)
   {
      jinit_Paintable_0();
      {
        this.allbinaryLayer = layerInterface;
        this.animationInterface = animationInterface;
        this.healthInterface = healthInterface;
        ((void (*)(void *, void *))JR_method(this.healthInterface, "addListener"))(this.healthInterface, this);
        this.onHealthChange();
      }
      return this;
   }
   virtual void onHealthChange()
   {
        this.animationInterface.onHealthChange(((int (*)(void *))JR_method(this.healthInterface, "getHealth"))(this.healthInterface) * this.allbinaryLayer.getWidth() / ((int (*)(void *))JR_method(this.healthInterface, "getMaxHealth"))(this.healthInterface));
   }
   virtual void paint(Graphics graphics)
   {
        this.animationInterface.paintXY(graphics, 0, 0);
   }
   virtual void paintThreed(Graphics graphics)
   {
        this.animationInterface.paintThreedXYZ(graphics, 0, 0, 0);
   }
};


void HealthBar_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


