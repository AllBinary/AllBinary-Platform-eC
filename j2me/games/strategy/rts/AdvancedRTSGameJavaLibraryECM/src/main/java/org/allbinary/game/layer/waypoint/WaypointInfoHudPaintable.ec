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
// package org.allbinary.game.layer.waypoint
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SelectionHudPaintable"
import "KeyValueDrawString"
import "NullPathFindingLayer"
import "PathFindingLayerInterface"
import "Font"
import "Graphics"
import "RTSLayer"

public class WaypointInfoHudPaintable : SelectionHudPaintable
{
public:
   KeyValueDrawString keyvalueDrawString;
   JObject rtsLayerP;
   int textLine2Y;

   void jfields_WaypointInfoHudPaintable()
   {
    this.rtsLayerP = (NullPathFindingLayer_jclinit(), NullPathFindingLayer_NULL_PATH_FINDING_LAYER);
   }
   WaypointInfoHudPaintable jinit_WaypointInfoHudPaintable_0()
   {
      jinit_SelectionHudPaintable_0();
      jfields_WaypointInfoHudPaintable();
      {
        this.keyvalueDrawString = (KeyValueDrawString { }).jinit_KeyValueDrawString_2(JR_lit("Owner: "), this.textX);
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        SelectionHudPaintable::updateMeasurement(graphics);
        font = graphics.getFont_0();
        this.textLine2Y = (this.y + font.getHeight_0());
   }
   virtual void updateSelectionInfo()
   {
      JObject jtemp1;
        RTSLayer rtsLayer;
        rtsLayer = ((RTSLayer)(this.rtsLayerP));
        this.setName(rtsLayer.getName());
        this.setAnimationInterface(rtsLayer.getVerticleBuildAnimationInterface());
        jtemp1 = rtsLayer.getParentLayer();
        this.keyvalueDrawString.update(((JString)((void * (*)(void *))JR_method(jtemp1, "getName"))(jtemp1)));
   }
   virtual void setRtsLayer(RTSLayer rtsLayer)
   {
        this.rtsLayerP = rtsLayer;
   }
   virtual JObject getRtsLayer()
   {
        return this.rtsLayerP;
   }
   virtual void paint(Graphics graphics)
   {
      Animation jtemp2;
        SelectionHudPaintable::paint(graphics);
        this.keyvalueDrawString.paint(graphics, this.textLine2Y);
        jtemp2 = this.getAnimationInterface();
        jtemp2.paintXY(graphics, this.imageX, this.y);
   }
};


void WaypointInfoHudPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


