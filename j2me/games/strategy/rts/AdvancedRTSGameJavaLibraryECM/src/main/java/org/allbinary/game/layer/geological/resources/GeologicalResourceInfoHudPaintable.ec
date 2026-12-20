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
// package org.allbinary.game.layer.geological.resources
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "WaypointInfoHudPaintable"
import "KeyValueDrawCharArray"
import "Font"
import "Graphics"
import "RTSLayer"
import "BasicArrayList"
import "GeologicalGeographicMapCellPosition"

public class GeologicalResourceInfoHudPaintable : WaypointInfoHudPaintable
{
public:
   KeyValueDrawCharArray keyvalueDrawString;
   int fontHeight;

   void jfields_GeologicalResourceInfoHudPaintable()
   {
    this.fontHeight = 0;
   }
   GeologicalResourceInfoHudPaintable jinit_GeologicalResourceInfoHudPaintable_0()
   {
      jinit_WaypointInfoHudPaintable_0();
      jfields_GeologicalResourceInfoHudPaintable();
      {
        this.keyvalueDrawString = (KeyValueDrawCharArray { }).jinit_KeyValueDrawCharArray_2((GeologicalResourceInfoHudPaintable_jclinit(), GeologicalResourceInfoHudPaintable_RESOURCES), this.textX);
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        WaypointInfoHudPaintable::updateMeasurement(graphics);
        font = graphics.getFont_0();
        this.fontHeight = (2 * font.getHeight_0());
   }
   virtual void updateSelectionInfo()
   {
      GeologicalResource jtemp1;
      PrimitiveLongUtil jtemp3;
      PrimitiveLongUtil jtemp4;
        RTSLayer rtsLayer;
        BasicArrayList list;
        int total;
        WaypointInfoHudPaintable::updateSelectionInfo();
        rtsLayer = ((RTSLayer)(this.rtsLayerP));
        list = rtsLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        total = 0;
        
        { int index; for (index = list.size(); --index >= 0; ) {
            GeologicalGeographicMapCellPosition geographicMapCellPosition;
            geographicMapCellPosition = ((GeologicalGeographicMapCellPosition)(list.get_(index)));
            jtemp1 = geographicMapCellPosition.getGeologicalResource();
            total += jtemp1.getTotal();
        } }
        jtemp3 = this.getPrimitiveLongUtil();
        jtemp4 = this.getPrimitiveLongUtil();
        this.keyvalueDrawString.update((void *)(jtemp3.getCharArray(total)), jtemp4.getCurrentTotalDigits());
   }
   virtual void paint(Graphics graphics)
   {
        WaypointInfoHudPaintable::paint(graphics);
        this.keyvalueDrawString.paint(graphics, (this.y + this.fontHeight));
   }
};

JString GeologicalResourceInfoHudPaintable_RESOURCES;

void GeologicalResourceInfoHudPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GeologicalResourceInfoHudPaintable_RESOURCES = JR_lit("Resources: ");
}


