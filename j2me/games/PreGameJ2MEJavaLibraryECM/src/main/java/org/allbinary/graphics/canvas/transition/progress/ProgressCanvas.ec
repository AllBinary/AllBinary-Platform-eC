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
// package org.allbinary.graphics.canvas.transition.progress
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RunnableCanvas"
import "PaintableInterface"
import "UpdateMyFontInterface"
import "BasicColor"
import "ProgressPaintable"
import "Paintable"
import "ABCustomGaugeItem"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "AllBinaryMidlet"
import "Processor"
import "PathFindingThreadPool"
import "ThreadPool"
import "ProgressEndListener"
import "NullCommandListener"
import "CanvasStrings"
import "StringUtil"
import "Font"
import "Graphics"
import "CommandListener"
import "GameCommandsFactory"
import "NullCanvas"
import "NullPaintable"
import "StringMaker"
import "SmallIntegerSingletonFactory"
import "PreLogUtil"

public class ProgressCanvas : RunnableCanvas
{
public:
   bool hasPainted;
   BasicColor backgroundBasicColor;
   Paintable GAUGE_PAINTABLE;
   float maxValue;
   ABCustomGaugeItem gauge;
   JString TEXT;
   MyFontProcessor updateMyFontProcessor;
   MyFontProcessor myFontProcessor;
   AllBinaryMidlet allbinaryMidlet;
   float value;
   JString text;
   bool background;
   JObject paintable;
   bool inProgress;
   Processor IN_GAME_PROCESSOR;
   Processor inGameProcessor;
   ProgressEndListener progressEndListener;
   JString backgroundLabel;
   JString START_BACKGROUND;
   JString ADD_PORTION;
   JString ADD_EARLY_PORTION;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PaintableInterface") || !strcmp(jname, "UpdateMyFontInterface") || RunnableCanvas::jimplements(jname);
   }

   void jfields_ProgressCanvas()
   {
    this.GAUGE_PAINTABLE = (ProgressPaintable { }).jinit_ProgressPaintable_1(this);
    this.maxValue = 100.0f;
    this.TEXT = this.commonStrings.LOADING;
    this.updateMyFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.allbinaryMidlet = AllBinaryMidlet_getNullInstance();
    this.text = this.TEXT;
    this.background = true;
    this.paintable = this.GAUGE_PAINTABLE;
    this.inProgress = false;
    this.IN_GAME_PROCESSOR = null /* Java anonymous class of Processor: not converted */;
    this.inGameProcessor = Processor_getInstance();
    this.progressEndListener = (ProgressEndListener_jclinit(), ProgressEndListener_instance);
    this.backgroundLabel = JR_lit("Background AI Game Loading...");
    this.START_BACKGROUND = JR_lit("startBackground");
    this.ADD_PORTION = JR_lit("addPortion");
    this.ADD_EARLY_PORTION = JR_lit("addEarlyPortion");
   }
   ProgressCanvas jinit_ProgressCanvas_3(JString title, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      CanvasStrings jtemp1;
      StringUtil jtemp2;
      {
        jtemp1 = CanvasStrings_getInstance();
        jinit_RunnableCanvas_3((NullCommandListener_jclinit(), NullCommandListener_NULL_COMMAND_LISTENER), jtemp1.EMPTY_CHILD_NAME_LIST, false);
        jfields_ProgressCanvas();
        this.backgroundBasicColor = backgroundBasicColor;
        jtemp2 = StringUtil_getInstance();
        this.gauge = (ABCustomGaugeItem { }).jinit_ABCustomGaugeItem_5(jtemp2.EMPTY_STRING, ((int) this.maxValue), 0, backgroundBasicColor, foregroundBasicColor);
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont_0();
        this.gauge.setHeight(font.getHeight_0() + 2);
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void init(AllBinaryMidlet gameMidlet)
   {
        this.allbinaryMidlet = gameMidlet;
   }
   virtual void update(Graphics graphics)
   {
   }
   virtual void initCommands(JObject cmdListener)
   {
   }
   virtual float getMaxValue()
   {
        return this.maxValue;
   }
   virtual void start()
   {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START_METHOD_NAME);
        this.setBackground(true);
        this.gauge.setHeight(30);
        this.gauge.setLabel(this.commonStrings.PLEASE_WAIT);
        this.setText(this.TEXT);
        this.setValue(0);
        this.inGameProcessor = Processor_getInstance();
        this.paintable = this.GAUGE_PAINTABLE;
        this.inProgress = 1;
   }
   virtual void startBackground(bool background)
   {
        this.logUtil.putF(this.commonStrings.START, this, this.START_BACKGROUND);
        this.setBackground(background);
        this.myFontProcessor = this.updateMyFontProcessor;
        this.gauge.setLabel(this.backgroundLabel);
        this.setText(this.TEXT);
        this.setValue(0);
        this.inGameProcessor = Processor_getInstance();
        this.paintable = this.GAUGE_PAINTABLE;
   }
   virtual void endActual()
   {
      GameCommandsFactory jtemp3;
        jtemp3 = GameCommandsFactory_getInstance();
        this.allbinaryMidlet.commandAction_2_CommandDisplayable(jtemp3.SHOW_GAME_CANVAS, (NullCanvas_jclinit(), NullCanvas_NULL_CANVAS));
        this.inProgress = 0;
        this.inGame();
   }
   virtual void inGame()
   {
        this.progressEndListener.onEndEvent();
        this.inGameProcessor = this.IN_GAME_PROCESSOR;
   }
   virtual void end()
   {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME);
        this.gauge.setValue(this.getMaxValue());
        this.endActual();
        this.paintable = NullPaintable_getInstance();
   }
   virtual void endFromInitialLazyLoadingComplete()
   {
        this.progressEndListener.onEndEvent();
        this.gauge.setValue(this.getMaxValue());
        this.inGameProcessor = this.IN_GAME_PROCESSOR;
   }
   virtual bool isInGame()
   {
        if (this.inGameProcessor == this.IN_GAME_PROCESSOR) {
            return true;
        }
        return false;
   }
   virtual void endIfPaintedSinceStart()
   {
   }
   virtual void addEarlyPortion(int value, JString text, int index)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      Integer jtemp7;
      SmallIntegerSingletonFactory jtemp8;
        jtemp8 = SmallIntegerSingletonFactory_getInstance();
        jtemp7 = jtemp8.getAt(index);
        jtemp6 = (StringMaker { }).jinit_StringMaker_0();
        jtemp5 = jtemp6.append(text);
        jtemp4 = jtemp5.append(jtemp7.toString());
        this.setText(jtemp4.toString());
        this.gauge.setValue(this.gauge.getValue() + this.getMaxValue() / ((float) value));
   }
   virtual void addPortion(int value, JString text, int index)
   {
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      Integer jtemp12;
      SmallIntegerSingletonFactory jtemp13;
        jtemp13 = SmallIntegerSingletonFactory_getInstance();
        jtemp12 = jtemp13.getAt(index);
        jtemp11 = (StringMaker { }).jinit_StringMaker_0();
        jtemp10 = jtemp11.append(text);
        jtemp9 = jtemp10.append(jtemp12.toString());
        this.setText(jtemp9.toString());
        PreLogUtil_put(this.text, this, this.ADD_PORTION);
        this.gauge.setValue(this.gauge.getValue() + this.getMaxValue() / ((float) value));
   }
   virtual void addNormalPortion(int value, JString text)
   {
        if (this.text != text) {
            PreLogUtil_put(text, this, this.ADD_PORTION);
        }
        this.setText(text);
        this.gauge.setValue(this.gauge.getValue() + this.getMaxValue() / ((float) value));
   }
   virtual void setValue(int value)
   {
        this.value = ((float) value);
        this.gauge.setValue(((float) value));
   }
   virtual void paint_1_Graphics(Graphics graphics)
   {
        ((void (*)(void *, void *))JR_method(this.paintable, "paint"))(this.paintable, graphics);
   }
   virtual void paint2(Graphics graphics)
   {
        this.myFontProcessor.process(graphics);
        graphics.setColor_1_int(this.backgroundBasicColor.intValue());
        graphics.fillRect_4_intintintint(0, 0, this.displayInfo.getLastWidth(), this.displayInfo.getLastHeight());
        this.gauge.paintXY(graphics, 0, 0);
        this.hasPainted = 1;
   }
   virtual void paintThreed(Graphics graphics)
   {
   }
   virtual float getValue()
   {
        return this.value;
   }
   virtual void setText(JString text)
   {
        this.text = text;
   }
   virtual JString getText()
   {
        return this.text;
   }
   virtual void setBackground(bool background)
   {
        this.background = background;
   }
   virtual bool isBackground()
   {
        return this.background;
   }
};


void ProgressCanvas_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


