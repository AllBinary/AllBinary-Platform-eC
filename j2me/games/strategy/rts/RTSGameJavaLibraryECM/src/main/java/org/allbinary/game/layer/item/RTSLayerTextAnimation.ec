/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer.item
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Animation"
import "UpdateMyFontInterface"
import "Image"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "Font"
import "Graphics"

public class RTSLayerTextAnimation : Animation
{
public:
   Image image;
   JString text;
   MyFontProcessor myFontProcessor;
   int fontHeight;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || Animation::jimplements(jname);
   }

   void jfields_RTSLayerTextAnimation()
   {
    this.myFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.fontHeight = 0;
   }
   RTSLayerTextAnimation jinit_RTSLayerTextAnimation_2(JString text, Image image)
   {
      jinit_Animation_0();
      jfields_RTSLayerTextAnimation();
      {
        this.text = text;
        this.image = image;
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont_0();
        this.fontHeight = font.getHeight_0();
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        int adjustedCostY;
        this.myFontProcessor.process(graphics);
        Animation::paintXY(graphics, x, y);
        adjustedCostY = this.image.getHeight_0() - this.fontHeight;
        graphics.drawString_4_Stringintintint(this.text, x, y + adjustedCostY, 0);
   }
};


void RTSLayerTextAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


