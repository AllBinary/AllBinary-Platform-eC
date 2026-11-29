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
// package org.allbinary.media.graphics.geography.map.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GeographicMapCellPositionEvent"
import "GeographicMapCellPositionEventHandler"
import "CellPositionFactory"
import "GeographicMapCellPositionTracking"

public class GeographicMapCellPositionEventUtil : JObject
{
public:
   GeographicMapCellPositionEvent geographicMapCellPositionEvent;
   GeographicMapCellPositionEventHandler geographicMapCellPositionEventHandler;

   void jfields_GeographicMapCellPositionEventUtil()
   {
    this.geographicMapCellPositionEventHandler = GeographicMapCellPositionEventHandler_getInstance();
   }
   GeographicMapCellPositionEventUtil jinit_GeographicMapCellPositionEventUtil_1(JObject anyType)
   {
      CellPositionFactory jtemp1;
      jinit_JObject_0();
      jfields_GeographicMapCellPositionEventUtil();
      {
        jtemp1 = CellPositionFactory_getInstance();
        this.geographicMapCellPositionEvent = (GeographicMapCellPositionEvent { }).jinit_GeographicMapCellPositionEvent_2(anyType, jtemp1.NONE);
      }
      return this;
   }
   virtual void update(GeographicMapCellPositionTracking geographicMapCellPositionTracking)
   {
        this.geographicMapCellPositionEvent.setGeographicMapCellPosition(geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition());
        this.geographicMapCellPositionEventHandler.fireEvent(this.geographicMapCellPositionEvent);
   }
   virtual void remove(GeographicMapCellPositionTracking geographicMapCellPositionTracking)
   {
        this.geographicMapCellPositionEvent.setGeographicMapCellPosition(geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition());
        this.geographicMapCellPositionEventHandler.fireRemoveEvent(this.geographicMapCellPositionEvent);
   }
};


void GeographicMapCellPositionEventUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


