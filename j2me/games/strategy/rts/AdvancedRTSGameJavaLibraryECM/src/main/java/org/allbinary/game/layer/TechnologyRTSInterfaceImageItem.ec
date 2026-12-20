/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
import "ABCustomImageItem"
import "UpdateMyFontInterface"
import "RTSInterface"
import "PrimitiveLongUtil"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "CharArrayFactory"
import "Image"
import "BasicColor"
import "Font"
import "NullImage"
import "Graphics"

public class TechnologyRTSInterfaceImageItem : ABCustomImageItem
{
public:
   JObject rtsInterface;
   PrimitiveLongUtil primitiveLongUtil;
   JString LEVEL;
   JString COST;
   JString DOLLAR;
   MyFontProcessor myFontProcessor;
   uint16 * costString;
   int costLength;
   uint16 * levelString;
   int levelLength;
   int adjustedCostLabelY;
   int adjustedCostX;
   int adjustedCostY;
   int adjustedLevelX;
   int adjustedLevelY;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || ABCustomImageItem::jimplements(jname);
   }

   void jfields_TechnologyRTSInterfaceImageItem()
   {
      CharArrayFactory jtemp1;
      CharArrayFactory jtemp2;
    this.primitiveLongUtil = PrimitiveLongUtil_createPowerOfTen(10000);
    this.LEVEL = JR_lit("Level");
    this.COST = JR_lit("Cost");
    this.DOLLAR = JR_lit("$");
    this.myFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    jtemp1 = CharArrayFactory_getInstance();
    this.costString = (void *)(jtemp1.getZeroCharArray());
    jtemp2 = CharArrayFactory_getInstance();
    this.levelString = (void *)(jtemp2.getZeroCharArray());
   }
   TechnologyRTSInterfaceImageItem jinit_TechnologyRTSInterfaceImageItem_6(JString label, Image img, int layout, JString altText, BasicColor basicColor, JObject rtsInterface)
   {
      {
        jinit_ABCustomImageItem_6(label, img, layout, altText, basicColor, 0);
        jfields_TechnologyRTSInterfaceImageItem();
        this.rtsInterface = rtsInterface;
        this.update();
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        int fontHeight;
        int imageHeight;
        Image image;
        font = graphics.getFont_0();
        fontHeight = font.getHeight_0();
        imageHeight = 0;
        image = this.getImage();
        if (image != (NullImage_jclinit(), NullImage_NULL_IMAGE)) {
            imageHeight = image.getHeight_0();
        }
        this.adjustedCostLabelY = -this.yOffset + imageHeight - (3 * fontHeight);
        this.adjustedCostY = -this.yOffset + imageHeight - (2 * fontHeight);
        this.adjustedCostX = 2 + (this.DOLLAR.length() * (fontHeight - 1));
        this.adjustedLevelY = -this.yOffset + imageHeight - fontHeight;
        this.adjustedLevelX = 2 + (this.LEVEL.length() * (fontHeight - 1));
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual JObject getRtsInterface()
   {
        return this.rtsInterface;
   }
   virtual void update()
   {
      JObject jtemp3;
      JObject jtemp4;
        jtemp3 = this.getRtsInterface();
        this.costString = (void *)(this.primitiveLongUtil.getCharArray(((int (*)(void *))JR_method(jtemp3, "getUpgradeCost"))(jtemp3)));
        jtemp4 = this.getRtsInterface();
        this.levelString = (void *)(this.primitiveLongUtil.getCharArray(((int (*)(void *))JR_method(jtemp4, "getLevel"))(jtemp4)));
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        int xa;
        this.myFontProcessor.process(graphics);
        ABCustomImageItem::paintXY(graphics, x, y);
        xa = x + 2;
        graphics.drawString_4_Stringintintint(this.COST, xa, y + this.adjustedCostLabelY, 0);
        graphics.drawString_4_Stringintintint(this.DOLLAR, xa, y + this.adjustedCostY, 0);
        graphics.drawChars_6_charAintintintintint((void *)(this.costString), 0, this.costLength, x + this.adjustedCostX, y + this.adjustedCostY, 0);
        graphics.drawString_4_Stringintintint(this.LEVEL, xa, y + this.adjustedLevelY, 0);
        graphics.drawChars_6_charAintintintintint((void *)(this.levelString), 0, this.levelLength, x + this.adjustedLevelX, y + this.adjustedLevelY, 0);
   }
};


void TechnologyRTSInterfaceImageItem_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


