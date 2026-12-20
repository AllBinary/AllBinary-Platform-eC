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
import "UpdateMyFontInterface"
import "StringUtil"
import "CollidableDestroyableDamageableLayer"
import "Font"
import "AndroidUtil"
import "Graphics"
import "BasicWeaponPart"
import "RTSLayer"

public class RTSLayerHudPaintable : SelectionHudPaintable
{
public:
   JString * weaponProperties;
   CollidableDestroyableDamageableLayer rtsLayer;
   int costY;
   int costY1;
   int fontHeight;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || SelectionHudPaintable::jimplements(jname);
   }

   void jfields_RTSLayerHudPaintable()
   {
      StringUtil jtemp1;
    jtemp1 = StringUtil_getInstance();
    this.weaponProperties = (void *)(jtemp1.getArrayInstance());
    this.rtsLayer = CollidableDestroyableDamageableLayer_getNullInstance();
   }
   RTSLayerHudPaintable jinit_RTSLayerHudPaintable_0()
   {
      jinit_SelectionHudPaintable_0();
      jfields_RTSLayerHudPaintable();
      {
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        SelectionHudPaintable::updateMeasurement(graphics);
        font = graphics.getFont_0();
        this.fontHeight = font.getHeight_0();
        this.costY1 = (this.y + ((JR_len(this.weaponProperties) + 1) * this.fontHeight));
        if (!AndroidUtil_isAndroid()) {
            this.costY = this.costY1;
        } else {
            this.costY = (this.y + ((JR_len(this.weaponProperties) + 2) * this.fontHeight));
        }
   }
   virtual void updateSelectionInfo()
   {
      CollidableDestroyableDamageableLayer jtemp2;
      CollidableDestroyableDamageableLayer jtemp3;
      WeaponProperties jtemp4;
        BasicWeaponPart partInterface;
        jtemp2 = this.getRtsLayer();
        this.setName(jtemp2.getName());
        jtemp3 = this.getRtsLayer();
        partInterface = ((BasicWeaponPart)(jtemp3.getPartInterfaceArray()[0]));
        jtemp4 = partInterface.getWeaponProperties();
        this.weaponProperties = (void *)(jtemp4.toStringArray());
        this.myFontProcessor = this.updateMyFontProcessor;
   }
   virtual void paint(Graphics graphics)
   {
        int size;
        SelectionHudPaintable::paint(graphics);
        size = JR_len(this.weaponProperties);
        { int index; for (index = 0; index < size; index++) {
            graphics.drawString_4_Stringintintint(this.weaponProperties[JR_index((void *)(this.weaponProperties), index)], this.textX, this.y + ((index + 1) * this.fontHeight), 0);
        } }
   }
   virtual void setRtsLayer(RTSLayer rtsLayer)
   {
        this.rtsLayer = rtsLayer;
   }
   CollidableDestroyableDamageableLayer getRtsLayer()
   {
        return this.rtsLayer;
   }
};

RTSLayerHudPaintable RTSLayerHudPaintable_instance;

void RTSLayerHudPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RTSLayerHudPaintable_instance = (RTSLayerHudPaintable { }).jinit_RTSLayerHudPaintable_0();
}

RTSLayerHudPaintable RTSLayerHudPaintable_getInstance()
{
        return (RTSLayerHudPaintable_jclinit(), RTSLayerHudPaintable_instance);
}


