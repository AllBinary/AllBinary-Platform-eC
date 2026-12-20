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
import "SelectionHudPaintable"
import "CollidableDestroyableDamageableLayer"
import "RTSLayerCompositePaintable"
import "Font"
import "MyFontProcessor"
import "Graphics"
import "CommonButtons"
import "DisplayInfoSingleton"
import "UpgradableWideRTSLayerPaintable"
import "RTSLayer"
import "CharArrayFactory"

public class UpgradableRTSLayerHudPaintable : SelectionHudPaintable
{
public:
   JString PERCENT;
   CollidableDestroyableDamageableLayer rtsLayer;
   int costY;
   int costY1;
   int percentCompleteX2;
   RTSLayerCompositePaintable rtsLayerCompositePaintableLateInit;
   int charHeight;
   int charWidth;
   int percentComplete;
   int percentCompleteX;
   uint16 * percentCompleteArray;
   int currentTotalDigits;

   void jfields_UpgradableRTSLayerHudPaintable()
   {
      CharArrayFactory jtemp1;
    this.PERCENT = JR_lit("%");
    this.rtsLayer = CollidableDestroyableDamageableLayer_getNullInstance();
    jtemp1 = CharArrayFactory_getInstance();
    this.percentCompleteArray = (void *)(jtemp1.getZeroCharArray());
   }
   UpgradableRTSLayerHudPaintable jinit_UpgradableRTSLayerHudPaintable_0()
   {
      jinit_SelectionHudPaintable_0();
      jfields_UpgradableRTSLayerHudPaintable();
      {
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        SelectionHudPaintable::updateMeasurement(graphics);
        font = graphics.getFont_0();
        this.charHeight = font.getHeight_0();
        this.charWidth = MyFontProcessor_defaultCharWidth(font);
   }
   virtual void update()
   {
        CommonButtons commonButtons;
        DisplayInfoSingleton displayInfoSingleton;
        SelectionHudPaintable::update();
        commonButtons = CommonButtons_getInstance();
        this.costY = (this.y + commonButtons.STANDARD_BUTTON_SIZE);
        this.costY1 = (this.y + commonButtons.STANDARD_BUTTON_SIZE - this.charHeight);
        this.percentCompleteX2 = this.imageX + commonButtons.STANDARD_BUTTON_SIZE - this.charWidth;
        displayInfoSingleton = DisplayInfoSingleton_getInstance();
        if (displayInfoSingleton.getLastWidth() > 320) {
            this.rtsLayerCompositePaintableLateInit = (UpgradableWideRTSLayerPaintable { }).jinit_UpgradableWideRTSLayerPaintable_1(this);
        } else {
            this.rtsLayerCompositePaintableLateInit = (RTSLayerCompositePaintable { }).jinit_RTSLayerCompositePaintable_1(this);
        }
   }
   virtual void updateSelectionInfo()
   {
        RTSLayer rtsLayer;
        rtsLayer = ((RTSLayer)(this.getRtsLayer()));
        this.rtsLayerCompositePaintableLateInit.update(rtsLayer);
        this.setAnimationInterface(rtsLayer.getVerticleBuildAnimationInterface());
        this.setName(rtsLayer.getName());
   }
   virtual void updateInfo()
   {
      PrimitiveLongUtil jtemp2;
      PrimitiveLongUtil jtemp3;
        RTSLayer rtsLayer;
        rtsLayer = ((RTSLayer)(this.getRtsLayer()));
        this.percentComplete = rtsLayer.getPercentComplete();
        if (this.percentComplete < 10) {
            this.percentCompleteX = 32;
        } else if (this.percentComplete < 100) {
            this.percentCompleteX = 24;
        } else {
            this.percentCompleteX = 16;
        }
        jtemp2 = this.getPrimitiveLongUtil();
        this.percentCompleteArray = (void *)(jtemp2.getCharArray(this.percentComplete));
        jtemp3 = this.getPrimitiveLongUtil();
        this.currentTotalDigits = jtemp3.getCurrentTotalDigits();
   }
   virtual void paint(Graphics graphics)
   {
      Animation jtemp4;
        SelectionHudPaintable::paint(graphics);
        this.rtsLayerCompositePaintableLateInit.paint(graphics);
        graphics.drawChars_6_charAintintintintint((void *)(this.percentCompleteArray), 0, this.currentTotalDigits, this.imageX + this.percentCompleteX, this.costY, 0);
        graphics.drawString_4_Stringintintint(this.PERCENT, this.percentCompleteX2, this.costY, 0);
        jtemp4 = this.getAnimationInterface();
        jtemp4.paintXY(graphics, this.imageX, this.y);
   }
   virtual void setRtsLayer(RTSLayer rtsLayer)
   {
        this.rtsLayer = rtsLayer;
   }
   virtual CollidableDestroyableDamageableLayer getRtsLayer()
   {
        return this.rtsLayer;
   }
};

UpgradableRTSLayerHudPaintable UpgradableRTSLayerHudPaintable_instance;

void UpgradableRTSLayerHudPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UpgradableRTSLayerHudPaintable_instance = (UpgradableRTSLayerHudPaintable { }).jinit_UpgradableRTSLayerHudPaintable_0();
}

UpgradableRTSLayerHudPaintable UpgradableRTSLayerHudPaintable_getInstance()
{
        return (UpgradableRTSLayerHudPaintable_jclinit(), UpgradableRTSLayerHudPaintable_instance);
}


