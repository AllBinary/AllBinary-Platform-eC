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
// package org.allbinary.game.ag.layer.hud.basic.life
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicHud"
import "PaintableInterface"
import "Life"
import "Animation"
import "BasicColorFactory"
import "Graphics"
import "DisplayChangeEvent"

public class LivesHudWidget : BasicHud
{
public:
   Life lifeInterface;
   int * xArray;
   Animation animationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PaintableInterface") || BasicHud::jimplements(jname);
   }
   LivesHudWidget jinit_LivesHudWidget_4(Animation animationInterface, Life lifeInterface, int location, int direction)
   {
      BasicColorFactory jtemp1;
      Life jtemp2;
      {
        int size;
        jtemp1 = BasicColorFactory_getInstance();
        jinit_BasicHud_4(location, direction, 2, jtemp1.WHITE);
        this.lifeInterface = lifeInterface;
        jtemp2 = this.getLifeInterface();
        size = ((int) jtemp2.getMaxlives());
        this.xArray = ((int *) JR_newArray(sizeof(int), size));
        this.animationInterface = animationInterface;
        this.updateMaxWidth = ((int) this.lifeInterface.getMaxlives()) * 16;
        this.updateMaxHeight = 16;
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
      Life jtemp3;
        int maxLives;
        BasicHud::updateMeasurement(graphics);
        jtemp3 = this.getLifeInterface();
        maxLives = ((int) jtemp3.getMaxlives());
        { int index; for (index = 0; index < maxLives; index++) {
            this.xArray[JR_index((void *)(this.xArray), index)] = this.getX() + (index * 16);
        } }
   }
   virtual void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
   {
        BasicHud::onDisplayChangeEvent(displayChangeEvent);
        this.myFontProcessor = this.updateMyFontProcessor;
   }
   virtual void setX(int x)
   {
        BasicHud::setX(x);
        this.myFontProcessor = this.updateMyFontProcessor;
   }
   virtual void paint(Graphics graphics)
   {
      Life jtemp5;
        this.myFontProcessor.process(graphics);
        jtemp5 = this.getLifeInterface();
        
        { int index; for (index = ((int) jtemp5.get_()); --index >= 0; ) {
            this.animationInterface.paintXY(graphics, this.xArray[JR_index((void *)(this.xArray), index)], this.getY());
        } }
   }
   virtual void paintThreed(Graphics graphics)
   {
   }
   virtual Life getLifeInterface()
   {
        return this.lifeInterface;
   }
};


void LivesHudWidget_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


