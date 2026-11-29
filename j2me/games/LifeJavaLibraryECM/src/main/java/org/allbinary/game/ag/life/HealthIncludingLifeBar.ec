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
// package org.allbinary.game.ag.life
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Paintable"
import "HealthListenerInterface"
import "HealthBarTwodAnimation"
import "AllBinaryLayer"
import "Life"
import "Health"
import "HealthBarAnimation"
import "HealthInterface"
import "Graphics"

public class HealthIncludingLifeBar : Paintable
{
public:
   HealthBarAnimation animationInterface;
   Life life;
   JObject healthInterface;
   AllBinaryLayer allbinaryLayer;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HealthListenerInterface") || Paintable::jimplements(jname);
   }
   HealthIncludingLifeBar jinit_HealthIncludingLifeBar_5(AllBinaryLayer layerInterface, Life life, Health healthInterface, HealthBarAnimation animationInterface, int direction)
   {
      jinit_Paintable_0();
      {
        this.allbinaryLayer = layerInterface;
        this.animationInterface = animationInterface;
        this.life = life;
        this.healthInterface = healthInterface;
        ((void (*)(void *, void *))JR_method(this.healthInterface, "addListener"))(this.healthInterface, this);
        this.onHealthChange();
      }
      return this;
   }
   virtual void onHealthChange()
   {
        this.animationInterface.onHealthChange(((((int (*)(void *))JR_method(this.healthInterface, "getHealth"))(this.healthInterface) + (((int (*)(void *))JR_method(this.healthInterface, "getMaxHealth"))(this.healthInterface) * ((int) this.life.get_()))) * this.allbinaryLayer.getWidth()) / (((int (*)(void *))JR_method(this.healthInterface, "getMaxHealth"))(this.healthInterface) + (((int (*)(void *))JR_method(this.healthInterface, "getMaxHealth"))(this.healthInterface) * ((int) this.life.getStartLives()))));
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


void HealthIncludingLifeBar_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

HealthIncludingLifeBar HealthIncludingLifeBar_createHealthIncludingLifeBar(AllBinaryLayer layerInterface, Life life, Health healthInterface, int location, int direction)
{
        return (HealthIncludingLifeBar { }).jinit_HealthIncludingLifeBar_5(layerInterface, life, healthInterface, (HealthBarTwodAnimation { }).jinit_HealthBarTwodAnimation_2(layerInterface, location), direction);
}


