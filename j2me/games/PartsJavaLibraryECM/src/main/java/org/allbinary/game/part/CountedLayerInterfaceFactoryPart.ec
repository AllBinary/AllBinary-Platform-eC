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
import "PartInterface"
import "UpdateMyFontInterface"
import "CountedPickedUpLayerInterfaceFactory"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "NullAnimationFactory"
import "Animation"
import "NullUtil"
import "PrimitiveLongUtil"
import "Font"
import "Graphics"
import "AllBinaryLayer"
import "ABHashtable"

public class CountedLayerInterfaceFactoryPart : JObject
{
public:
   MyFontProcessor updateMyFontProcessor;
   MyFontProcessor myFontProcessor;
   Animation animationInterface;
   int total;
   uint16 * totalString;
   int xOffset;
   CountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory;
   PrimitiveLongUtil primitiveLongUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PartInterface") || !strcmp(jname, "UpdateMyFontInterface") || !strcmp(jname, "PaintableInterface") || !strcmp(jname, "AnimationInterfaceCompositeInterface") || JObject::jimplements(jname);
   }

   void jfields_CountedLayerInterfaceFactoryPart()
   {
      NullAnimationFactory jtemp1;
      NullUtil jtemp2;
    this.updateMyFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    jtemp1 = NullAnimationFactory_getFactoryInstance();
    this.animationInterface = jtemp1.getInstance1(0);
    jtemp2 = NullUtil_getInstance();
    this.totalString = jtemp2.NULL_CHAR_ARRAY;
    this.countedPickedUpLayerInterfaceFactory = (CountedPickedUpLayerInterfaceFactory_jclinit(), CountedPickedUpLayerInterfaceFactory_NULL_COUNTED_PICKUP_LAYER_FACTORY);
   }
   CountedLayerInterfaceFactoryPart jinit_CountedLayerInterfaceFactoryPart_2(int total, CountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory)
   {
      jinit_JObject_0();
      jfields_CountedLayerInterfaceFactoryPart();
      {
        this.primitiveLongUtil = PrimitiveLongUtil_createPowerOfTen(1000);
        this.init(total, countedPickedUpLayerInterfaceFactory);
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont_0();
        this.setXOffset(font.charsWidth_3_charAintint((void *)(this.totalString), 0, this.primitiveLongUtil.getCurrentTotalDigits()) + (font.getSize_0() >> 1));
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   void init(int total, CountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory)
   {
        this.setCountedPickedUpLayerInterfaceFactory(countedPickedUpLayerInterfaceFactory);
        this.total = total;
   }
   virtual AllBinaryLayer getInstance4(ABHashtable hashtable, int x, int y, int z)
   {
      CountedPickedUpLayerInterfaceFactory jtemp3;
        if (this.total > 0) {
            this.setTotal(this.total - 1);
            jtemp3 = this.getCountedPickedUpLayerInterfaceFactory();
            return jtemp3.getNextInstance(hashtable, x, y, z);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("No more left. Could use a listener to automatically remove")));
        }
   }
   virtual int getTotal()
   {
        return this.total;
   }
   virtual void setTotal(int total)
   {
        this.total = total;
        this.totalString = (void *)(this.primitiveLongUtil.getCharArray(total));
        this.myFontProcessor = this.updateMyFontProcessor;
   }
   virtual void paint(Graphics graphics)
   {
        this.myFontProcessor.process(graphics);
   }
   virtual void paintThreed(Graphics graphics)
   {
   }
   virtual Animation getAnimationInterface()
   {
        return this.animationInterface;
   }
   virtual void setAnimationInterface(Animation animationInterface)
   {
        this.animationInterface = animationInterface;
   }
   virtual int getXOffset()
   {
        return this.xOffset;
   }
   void setXOffset(int totalStringWidth)
   {
        this.xOffset = totalStringWidth;
   }
   virtual uint16 * getTotalString()
   {
        return this.totalString;
   }
   virtual CountedPickedUpLayerInterfaceFactory getCountedPickedUpLayerInterfaceFactory()
   {
        return this.countedPickedUpLayerInterfaceFactory;
   }
   virtual void setCountedPickedUpLayerInterfaceFactory(CountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory)
   {
        this.countedPickedUpLayerInterfaceFactory = countedPickedUpLayerInterfaceFactory;
   }
};

CountedLayerInterfaceFactoryPart CountedLayerInterfaceFactoryPart_NULL_COUNTED_LAYER_INTERFACE_FACTORY;

void CountedLayerInterfaceFactoryPart_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CountedLayerInterfaceFactoryPart_NULL_COUNTED_LAYER_INTERFACE_FACTORY = (CountedLayerInterfaceFactoryPart { }).jinit_CountedLayerInterfaceFactoryPart_2(0, (CountedPickedUpLayerInterfaceFactory_jclinit(), CountedPickedUpLayerInterfaceFactory_NULL_COUNTED_PICKUP_LAYER_FACTORY));
}


