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
// package org.allbinary.game.ag.layer.hud.basic.health
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicHud"
import "PaintableInterface"
import "HealthListenerInterface"
import "Animation"
import "Health"
import "GameTickTimeDelayHelperFactory"
import "GameTickTimeDelayHelper"
import "BasicColorFactory"
import "NoTimeDelayHelper"
import "TimeDelayHelper"
import "Graphics"

public class HealthHudWidget : BasicHud
{
public:
   int healthScale;
   Animation animationInterface;
   Health healthInterface;
   int max;
   int * xArray;
   GameTickTimeDelayHelper gameTickTimeDelayHelper;
   TimeDelayHelper timeDelayHelper;
   TimeDelayHelper slowBeatTimeDelayHelper;
   TimeDelayHelper mediumBeatTimeDelayHelper;
   TimeDelayHelper fastBeatTimeDelayHelper;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PaintableInterface") || !strcmp(jname, "HealthListenerInterface") || BasicHud::jimplements(jname);
   }

   void jfields_HealthHudWidget()
   {
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_getInstance();
    this.timeDelayHelper = (NoTimeDelayHelper_jclinit(), NoTimeDelayHelper_SINGLETON);
    this.slowBeatTimeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(1280);
    this.mediumBeatTimeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(640);
    this.fastBeatTimeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(320);
   }
   HealthHudWidget jinit_HealthHudWidget_4(Animation animationInterface, Health healthInterface, int location, int direction)
   {
      BasicColorFactory jtemp1;
      {
        jtemp1 = BasicColorFactory_getInstance();
        jinit_BasicHud_4(location, direction, 2, jtemp1.WHITE);
        jfields_HealthHudWidget();
        this.animationInterface = animationInterface;
        this.healthInterface = healthInterface;
        this.healthInterface.addListener(this);
        this.healthScale = (this.healthInterface.getMaxHealth() / 6) + 1;
        this.onHealthChange();
        this.updateMaxWidth = healthInterface.getMaxHealth() * 16;
        this.updateMaxHeight = 16;
        this.xArray = ((int *) JR_newArray(sizeof(int), 30));
        this.update();
      }
      return this;
   }
   void update()
   {
        if (this.xArray != null) {
            { int index; for (index = 0; index < JR_len(this.xArray); index++) {
                this.xArray[JR_index((void *)(this.xArray), index)] = this.getX() + (index * 16);
            } }
        }
   }
   virtual void setX(int x)
   {
        BasicHud::setX(x);
        this.update();
   }
   virtual void onHealthChange()
   {
        this.max = (this.healthInterface.getHealth() / this.healthScale);
        this.timeDelayHelper = (NoTimeDelayHelper_jclinit(), NoTimeDelayHelper_SINGLETON);
        if (this.max <= 1 && this.healthInterface.isAlive()) {
            this.max = 1;
            if (this.healthScale - this.healthInterface.getHealth() > (this.healthScale * 2) / 3) {
                this.timeDelayHelper = this.slowBeatTimeDelayHelper;
            } else if (this.healthScale - this.healthInterface.getHealth() > this.healthScale / 3) {
                this.timeDelayHelper = this.mediumBeatTimeDelayHelper;
            } else {
                this.timeDelayHelper = this.fastBeatTimeDelayHelper;
            }
        }
   }
   virtual void paint(Graphics graphics)
   {
        this.myFontProcessor.process(graphics);
        { int index; for (index = 0; index < this.max; index++) {
            if (this.timeDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
                this.animationInterface.paintXY(graphics, this.xArray[JR_index((void *)(this.xArray), index)], this.getY());
            }
        } }
   }
   virtual void paintThreed(Graphics graphics)
   {
   }
};


void HealthHudWidget_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


