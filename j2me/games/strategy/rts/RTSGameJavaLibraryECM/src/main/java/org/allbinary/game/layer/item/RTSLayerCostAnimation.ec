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
import "TechEventListenerInterface"
import "UpdateMyFontInterface"
import "LogUtil"
import "PrimitiveLongUtil"
import "Image"
import "CostLayerInterfaceFactoryInterface"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "NullUtil"
import "Font"
import "Graphics"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "CommonStrings"

public class RTSLayerCostAnimation : Animation
{
public:
   LogUtil logUtil;
   PrimitiveLongUtil primitiveLongUtil;
   JString DOLLAR;
   Image image;
   JObject layerInterfaceFactoryInterface;
   MyFontProcessor myFontProcessor;
   uint16 * costString;
   int len;
   int adjustedCostX;
   int fontHeight;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TechEventListenerInterface") || !strcmp(jname, "UpdateMyFontInterface") || !strcmp(jname, "EventListenerInterface") || Animation::jimplements(jname);
   }

   void jfields_RTSLayerCostAnimation()
   {
      NullUtil jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.primitiveLongUtil = PrimitiveLongUtil_createPowerOfTen(10000);
    this.DOLLAR = JR_lit("$");
    this.myFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    jtemp1 = NullUtil_getInstance();
    this.costString = jtemp1.NULL_CHAR_ARRAY;
    this.fontHeight = 0;
   }
   RTSLayerCostAnimation jinit_RTSLayerCostAnimation_2(Image image, JObject layerInterfaceFactoryInterface)
   {
      jinit_Animation_0();
      jfields_RTSLayerCostAnimation();
      {
        this.image = image;
        this.layerInterfaceFactoryInterface = layerInterfaceFactoryInterface;
        this.update();
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont_0();
        this.fontHeight = font.getHeight_0();
        this.adjustedCostX = font.stringWidth_1_String(this.DOLLAR);
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void onEvent(AllBinaryEventObject event)
   {
      EventStrings jtemp2;
        jtemp2 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp2.PERFORMANCE_MESSAGE, this);
   }
   virtual void onTechEvent(AllBinaryEventObject event)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.update();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("onTechEvent"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void update()
   {
        this.len = 0;
        this.costString = (void *)(this.primitiveLongUtil.getCharArray(((int (*)(void *))JR_method(this.layerInterfaceFactoryInterface, "getCost"))(this.layerInterfaceFactoryInterface)));
        this.len = this.primitiveLongUtil.getCurrentTotalDigits();
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        int adjustedCostY;
        int xa;
        this.myFontProcessor.process(graphics);
        Animation::paintXY(graphics, x, y);
        adjustedCostY = this.image.getHeight_0() - this.fontHeight;
        xa = x + 2;
        graphics.drawString_4_Stringintintint(this.DOLLAR, xa, y + adjustedCostY, 0);
        graphics.drawChars_6_charAintintintintint((void *)(this.costString), 0, this.len, x + this.adjustedCostX, y + adjustedCostY, 0);
   }
};


void RTSLayerCostAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


