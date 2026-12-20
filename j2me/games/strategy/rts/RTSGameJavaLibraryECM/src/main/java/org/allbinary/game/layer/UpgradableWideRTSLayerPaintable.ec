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
import "RTSLayerCompositePaintable"
import "StringUtil"
import "UpgradableRTSLayerHudPaintable"
import "StringMaker"
import "CommonSeps"
import "RTSLayer"
import "Graphics"

public class UpgradableWideRTSLayerPaintable : RTSLayerCompositePaintable
{
public:
   JString cost;

   void jfields_UpgradableWideRTSLayerPaintable()
   {
      StringUtil jtemp1;
    jtemp1 = StringUtil_getInstance();
    this.cost = jtemp1.EMPTY_STRING;
   }
   UpgradableWideRTSLayerPaintable jinit_UpgradableWideRTSLayerPaintable_1(UpgradableRTSLayerHudPaintable upgradableRTSLayerHudPaintable)
   {
      {
        jinit_RTSLayerCompositePaintable_1(upgradableRTSLayerHudPaintable);
        jfields_UpgradableWideRTSLayerPaintable();
      }
      return this;
   }
   virtual void update(RTSLayer rtsLayer)
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      CommonSeps jtemp6;
        RTSLayerCompositePaintable::update(rtsLayer);
        jtemp6 = CommonSeps_getInstance();
        jtemp5 = (StringMaker { }).jinit_StringMaker_0();
        jtemp4 = jtemp5.append(this.getUpgradeCost());
        jtemp3 = jtemp4.append(jtemp6.SPACE);
        jtemp2 = jtemp3.append(this.getDownGradeCost());
        this.setCost(jtemp2.toString());
   }
   virtual void paint(Graphics graphics)
   {
        graphics.drawString_4_Stringintintint(this.getCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, 0);
   }
   virtual void setCost(JString cost)
   {
        this.cost = cost;
   }
   virtual JString getCost()
   {
        return this.cost;
   }
};


void UpgradableWideRTSLayerPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


