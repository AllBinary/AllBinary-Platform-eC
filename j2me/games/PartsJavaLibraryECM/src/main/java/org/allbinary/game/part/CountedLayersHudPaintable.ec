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
// package org.allbinary.game.part
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PaintableInterface"
import "UpdateMyFontInterface"
import "DisplayInfoSingleton"
import "PartInterface"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "Font"
import "Graphics"
import "CountedLayerInterfaceFactoryPart"
import "PickedUpLayerInterfaceFactoryInterface"
import "AllBinaryLayer"

public class CountedLayersHudPaintable : JObject
{
public:
   DisplayInfoSingleton displayInfoSingleton;
   JObject * partInterfaceArray;
   int countedTotalStringColor;
   int countedPartsBorder;
   int startIndex;
   int dropSize;
   MyFontProcessor myFontProcessor;
   int height;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PaintableInterface") || !strcmp(jname, "UpdateMyFontInterface") || JObject::jimplements(jname);
   }

   void jfields_CountedLayersHudPaintable()
   {
    this.displayInfoSingleton = DisplayInfoSingleton_getInstance();
    this.myFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
   }
   CountedLayersHudPaintable jinit_CountedLayersHudPaintable_5(JObject * partInterfaceArray, int dropSize, int startIndex, int countedTotalStringColor, int countedPartsBorder)
   {
      jinit_JObject_0();
      jfields_CountedLayersHudPaintable();
      {
        this.partInterfaceArray = partInterfaceArray;
        this.startIndex = startIndex;
        this.countedTotalStringColor = countedTotalStringColor;
        this.countedPartsBorder = countedPartsBorder;
        this.dropSize = dropSize;
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont_0();
        this.height = font.getHeight_0();
        if (this.dropSize > font.getHeight_0()) {
            this.height = this.dropSize;
        }
        if (CountedLayersHudPaintable_XXStringWidth == 0) {
            JString XXString;
            XXString = JR_lit("XX");
            CountedLayersHudPaintable_XXStringWidth = font.stringWidth_1_String(XXString);
        }
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void paint(Graphics graphics)
   {
        int lastWidth;
        int widthEdge;
        int size;
        int count;
        int y;
        CountedLayerInterfaceFactoryPart countedLayerInterfaceFactory;
        JObject pickedUpLayerInterfaceFactoryInterface;
        AllBinaryLayer layerInterface;
        uint16 * charArray;
        this.myFontProcessor.process(graphics);
        lastWidth = this.displayInfoSingleton.getLastWidth();
        widthEdge = lastWidth - this.dropSize;
        size = JR_len(this.partInterfaceArray);
        count = 0;
        y = 0;
        countedLayerInterfaceFactory = null;
        pickedUpLayerInterfaceFactoryInterface = null;
        layerInterface = null;
        charArray = null;
        { int index; for (index = this.startIndex; index < size; index++) {
            countedLayerInterfaceFactory = ((CountedLayerInterfaceFactoryPart)(this.partInterfaceArray[JR_index((void *)(this.partInterfaceArray), index)]));
            if (countedLayerInterfaceFactory.getTotal() > 0) {
                pickedUpLayerInterfaceFactoryInterface = countedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory();
                layerInterface = ((AllBinaryLayer)((void * (*)(void *))JR_method(pickedUpLayerInterfaceFactoryInterface, "getIconLayer"))(pickedUpLayerInterfaceFactoryInterface));
                y = 40 + (count * this.height);
                layerInterface.setPosition(widthEdge, y, layerInterface.getZP());
                layerInterface.paint(graphics);
                graphics.setColor_1_int(this.countedTotalStringColor);
                countedLayerInterfaceFactory.paint(graphics);
                charArray = (void *)(countedLayerInterfaceFactory.getTotalString());
                graphics.drawChars_6_charAintintintintint((void *)(charArray), 0, JR_len(charArray), widthEdge - countedLayerInterfaceFactory.getXOffset(), y, 0);
                count++;
            }
        } }
        if (count > 0) {
            graphics.setColor_1_int(this.countedPartsBorder);
            graphics.drawRect_4_intintintint(lastWidth - (CountedLayersHudPaintable_XXStringWidth + this.dropSize), 40, CountedLayersHudPaintable_XXStringWidth + this.dropSize, (count * this.height) + 3);
        }
   }
   virtual void paintThreed(Graphics graphics)
   {
   }
};

int CountedLayersHudPaintable_XXStringWidth = 0;

void CountedLayersHudPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


