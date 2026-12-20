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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InitUpdatePaintable"
import "UpdateMyFontInterface"
import "CommonButtons"
import "PrimitiveLongUtil"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "BasicColorFactory"
import "BasicColor"
import "StringUtil"
import "NullAnimationFactory"
import "Animation"
import "Font"
import "Graphics"
import "TouchButtonLocationHelper"
import "DisplayInfoSingleton"

public class SelectionHudPaintable : InitUpdatePaintable
{
public:
   int y;
   PrimitiveLongUtil primitiveLongUtil;
   MyFontProcessor updateMyFontProcessor;
   MyFontProcessor myFontProcessor;
   int x;
   int textX;
   int imageX;
   BasicColor basicColor;
   int color;
   int width;
   int height;
   JString name;
   Animation animationInterface;
   int backgroundColor;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || InitUpdatePaintable::jimplements(jname);
   }

   void jfields_SelectionHudPaintable()
   {
      CommonButtons jtemp1;
      BasicColorFactory jtemp2;
      StringUtil jtemp3;
      NullAnimationFactory jtemp4;
      BasicColorFactory jtemp5;
    jtemp1 = CommonButtons_getInstance();
    this.y = jtemp1.STANDARD_BUTTON_SIZE + 17;
    this.updateMyFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    jtemp2 = BasicColorFactory_getInstance();
    this.basicColor = jtemp2.BLACK;
    jtemp3 = StringUtil_getInstance();
    this.name = jtemp3.EMPTY_STRING;
    jtemp4 = NullAnimationFactory_getFactoryInstance();
    this.animationInterface = jtemp4.getInstance1(0);
    jtemp5 = BasicColorFactory_getInstance();
    this.backgroundColor = jtemp5.GREY.intValue();
   }
   SelectionHudPaintable jinit_SelectionHudPaintable_0()
   {
      jinit_InitUpdatePaintable_0();
      jfields_SelectionHudPaintable();
      {
        this.update();
        this.primitiveLongUtil = PrimitiveLongUtil_createPowerOfTen(10000);
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        CommonButtons commonButtons;
        Font font;
        commonButtons = CommonButtons_getInstance();
        font = graphics.getFont_0();
        this.setHeight(commonButtons.STANDARD_BUTTON_SIZE + font.getHeight_0());
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void update()
   {
        CommonButtons commonButtons;
        TouchButtonLocationHelper touchButtonLocationHelper;
        DisplayInfoSingleton displayInfoSingleton;
        commonButtons = CommonButtons_getInstance();
        touchButtonLocationHelper = (TouchButtonLocationHelper { }).jinit_TouchButtonLocationHelper_0();
        displayInfoSingleton = DisplayInfoSingleton_getInstance();
        this.x = commonButtons.STANDARD_BUTTON_SIZE + touchButtonLocationHelper.getColumnsRemainderHalf();
        this.textX = this.getX() + 4;
        this.width = displayInfoSingleton.getLastWidth() - this.getX() * 2;
        this.imageX = this.getWidth() + touchButtonLocationHelper.getColumnsRemainderHalf() - 10;
        this.myFontProcessor = this.updateMyFontProcessor;
   }
   virtual void updateSelectionInfo()
   {
   }
   virtual void updateInfo()
   {
   }
   virtual PrimitiveLongUtil getPrimitiveLongUtil()
   {
        return this.primitiveLongUtil;
   }
   virtual void setAnimationInterface(Animation animationInterface)
   {
        this.animationInterface = animationInterface;
   }
   virtual Animation getAnimationInterface()
   {
        return this.animationInterface;
   }
   virtual void setName(JString name)
   {
        this.name = name;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
        this.basicColor = basicColor;
        this.setColor(basicColor.intValue());
   }
   virtual BasicColor getBasicColorP()
   {
        return this.basicColor;
   }
   virtual void setColor(int color)
   {
        this.color = color;
   }
   virtual int getColor()
   {
        return this.color;
   }
   virtual int getWidth()
   {
        return this.width;
   }
   virtual void setHeight(int height)
   {
        this.height = height;
   }
   virtual int getHeight()
   {
        return this.height;
   }
   virtual int getX()
   {
        return this.x;
   }
   virtual void paint(Graphics graphics)
   {
        this.myFontProcessor.process(graphics);
        graphics.setColor_1_int(this.backgroundColor);
        graphics.drawRect_4_intintintint(this.getX(), this.y, this.getWidth(), this.getHeight());
        graphics.setColor_1_int(this.getColor());
        graphics.drawString_4_Stringintintint(this.getName(), this.textX, this.y, 0);
   }
};


void SelectionHudPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


