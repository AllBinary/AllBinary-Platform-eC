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
import "Paintable"
import "StringUtil"
import "UpgradableRTSLayerHudPaintable"
import "StringMaker"
import "RTSLayer"
import "Graphics"

public class RTSLayerCompositePaintable : Paintable
{
public:
   JString upgradeCost;
   JString downGradeCost;
   JString UPGRADE;
   JString DOWNGRADE;
   UpgradableRTSLayerHudPaintable upgradableRTSLayerHudPaintable;

   void jfields_RTSLayerCompositePaintable()
   {
      StringUtil jtemp1;
      StringUtil jtemp2;
    jtemp1 = StringUtil_getInstance();
    this.upgradeCost = jtemp1.EMPTY_STRING;
    jtemp2 = StringUtil_getInstance();
    this.downGradeCost = jtemp2.EMPTY_STRING;
    this.UPGRADE = JR_lit("Up: $");
    this.DOWNGRADE = JR_lit("Down: $-");
   }
   RTSLayerCompositePaintable jinit_RTSLayerCompositePaintable_1(UpgradableRTSLayerHudPaintable upgradableRTSLayerHudPaintable)
   {
      jinit_Paintable_0();
      jfields_RTSLayerCompositePaintable();
      {
        this.upgradableRTSLayerHudPaintable = upgradableRTSLayerHudPaintable;
      }
      return this;
   }
   virtual void update(RTSLayer rtsLayer)
   {
      StringUtil jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringUtil jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
        if (rtsLayer.isUpgradeable()) {
            jtemp6 = (StringMaker { }).jinit_StringMaker_0();
            jtemp5 = jtemp6.append(this.UPGRADE);
            jtemp4 = jtemp5.appendint(((int) rtsLayer.getUpgradeCost()));
            this.setUpgradeCost(jtemp4.toString());
        } else {
            jtemp3 = StringUtil_getInstance();
            this.setUpgradeCost(jtemp3.EMPTY_STRING);
        }
        if (rtsLayer.isDowngradeable()) {
            jtemp10 = (StringMaker { }).jinit_StringMaker_0();
            jtemp9 = jtemp10.append(this.DOWNGRADE);
            jtemp8 = jtemp9.appendint(rtsLayer.getDowngradeCost());
            this.setDownGradeCost(jtemp8.toString());
        } else {
            jtemp7 = StringUtil_getInstance();
            this.setDownGradeCost(jtemp7.EMPTY_STRING);
        }
   }
   virtual void paint(Graphics graphics)
   {
        graphics.drawString_4_Stringintintint(this.getDownGradeCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY1, 0);
        graphics.drawString_4_Stringintintint(this.getUpgradeCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, 0);
   }
   virtual void setUpgradeCost(JString upgradeCost)
   {
        this.upgradeCost = upgradeCost;
   }
   virtual JString getUpgradeCost()
   {
        return this.upgradeCost;
   }
   virtual void setDownGradeCost(JString downGradeCost)
   {
        this.downGradeCost = downGradeCost;
   }
   virtual JString getDownGradeCost()
   {
        return this.downGradeCost;
   }
};


void RTSLayerCompositePaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


