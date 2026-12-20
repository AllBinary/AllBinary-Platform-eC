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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InitUpdatePaintable"
import "UpdateMyFontInterface"
import "FontDebugFactory"
import "BasicColorSetUtil"
import "AllBinaryGameCanvas"
import "Font"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "BasicColorFactory"
import "BasicColor"
import "NullUtil"
import "Anchor"
import "Graphics"
import "DisplayInfoSingleton"
import "StringUtil"
import "StringMaker"

public class StartIntermissionPaintable : InitUpdatePaintable
{
public:
   FontDebugFactory fontDebugFactory;
   BasicColorSetUtil basicSetColorUtil;
   AllBinaryGameCanvas gameCanvas;
   JString * stringArray;
   int fontSize;
   Font font;
   int * lastWidth;
   MyFontProcessor updateMyFontProcessor;
   MyFontProcessor myFontProcessor;
   BasicColor basicColor;
   int color;
   int * lineYOffsetArray;
   bool hasChanged;
   int anchor;
   int fontHeightP;
   JString BEGIN_LEVEL;
   JString EMPTY_STRING;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || InitUpdatePaintable::jimplements(jname);
   }

   void jfields_StartIntermissionPaintable()
   {
      BasicColorFactory jtemp1;
      NullUtil jtemp2;
      StringUtil jtemp4;
    this.fontDebugFactory = FontDebugFactory_getInstance();
    this.basicSetColorUtil = BasicColorSetUtil_getInstance();
    this.updateMyFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    jtemp1 = BasicColorFactory_getInstance();
    this.basicColor = jtemp1.BLACK;
    jtemp2 = NullUtil_getInstance();
    this.lineYOffsetArray = jtemp2.NULL_INT_ARRAY;
    this.hasChanged = true;
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
    this.BEGIN_LEVEL = JR_lit("Begin Level ");
    jtemp4 = StringUtil_getInstance();
    this.EMPTY_STRING = jtemp4.EMPTY_STRING;
   }
   StartIntermissionPaintable jinit_StartIntermissionPaintable_4(AllBinaryGameCanvas gameCanvas, JString * stringArray, BasicColor basicColor, Font font)
   {
      jinit_InitUpdatePaintable_0();
      jfields_StartIntermissionPaintable();
      {
        this.gameCanvas = gameCanvas;
        this.stringArray = stringArray;
        this.lastWidth = ((int *) JR_newArray(sizeof(int), JR_len(this.stringArray)));
        this.setBasicColorP(basicColor);
        this.color = basicColor.intValue();
        this.fontSize = font.getSize_0();
        this.font = font;
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont_0();
        this.fontHeightP = font.getHeight_0();
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void paint(Graphics graphics)
   {
      Font jtemp3;
        Font existingFont;
        DisplayInfoSingleton displayInfo;
        int beginWidth;
        this.myFontProcessor.process(graphics);
        existingFont = graphics.getFont_0();
        this.fontDebugFactory.setFont(this.font, graphics);
        displayInfo = DisplayInfoSingleton_getInstance();
        this.basicSetColorUtil.setBasicColorP3(graphics, this.basicColor, this.color);
        beginWidth = 0;
        { int index; for (index = JR_len(this.lineYOffsetArray) - 1; index >= 0; index--) {
            if (this.hasChanged) {
                jtemp3 = graphics.getFont_0();
                this.lastWidth[JR_index((void *)(this.lastWidth), index)] = (jtemp3.stringWidth_1_String(this.stringArray[JR_index((void *)(this.stringArray), index)]) >> 1);
            }
            beginWidth = this.lastWidth[JR_index((void *)(this.lastWidth), index)];
            graphics.drawString_4_Stringintintint(this.stringArray[JR_index((void *)(this.stringArray), index)], displayInfo.getLastHalfWidth() - beginWidth, displayInfo.getLastHalfHeight() - this.lineYOffsetArray[JR_index((void *)(this.lineYOffsetArray), index)], this.anchor);
        } }
        this.hasChanged = 0;
        this.fontDebugFactory.setFont(existingFont, graphics);
   }
   virtual void update()
   {
      GameInfo jtemp5;
      AllBinaryGameLayerManager jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
        int level;
        jtemp6 = this.gameCanvas.getLayerManager();
        jtemp5 = jtemp6.getGameInfo();
        level = jtemp5.getCurrentLevel();
        jtemp9 = (StringMaker { }).jinit_StringMaker_0();
        jtemp8 = jtemp9.append(this.BEGIN_LEVEL);
        jtemp7 = jtemp8.appendint(level);
        this.stringArray[JR_index((void *)(this.stringArray), 0)] = jtemp7.toString();
        { int index; for (index = JR_len(this.stringArray) - 1; index >= 1; index--) {
            this.stringArray[JR_index((void *)(this.stringArray), index)] = this.EMPTY_STRING;
        } }
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
        this.basicColor = basicColor;
   }
   virtual BasicColor getBasicColorP()
   {
        return this.basicColor;
   }
};


void StartIntermissionPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


