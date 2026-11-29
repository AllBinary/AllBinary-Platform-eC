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
import "AllBinaryEventObject"
import "CellPositionFactory"
import "CellPosition"
import "GeographicMapCellPosition"
import "StringMaker"
import "StringUtil"

public class GeographicMapCellPositionEvent : AllBinaryEventObject
{
public:
   CellPosition geographicMapCellPosition;

   void jfields_GeographicMapCellPositionEvent()
   {
      CellPositionFactory jtemp1;
    jtemp1 = CellPositionFactory_getInstance();
    this.geographicMapCellPosition = jtemp1.NONE;
   }
   GeographicMapCellPositionEvent jinit_GeographicMapCellPositionEvent_2(JObject anyType, CellPosition geographicMapCellPosition)
   {
      {
        jinit_AllBinaryEventObject_1(anyType);
        jfields_GeographicMapCellPositionEvent();
        this.geographicMapCellPosition = geographicMapCellPosition;
      }
      return this;
   }
   virtual void init(JObject anyType)
   {
        this.setSource(anyType);
   }
   virtual void setGeographicMapCellPosition(GeographicMapCellPosition geographicMapCellPosition)
   {
        this.geographicMapCellPosition = geographicMapCellPosition;
   }
   virtual GeographicMapCellPosition getGeographicMapCellPosition()
   {
        return ((GeographicMapCellPosition)(this.geographicMapCellPosition));
   }
   virtual JString toString()
   {
      StringUtil jtemp2;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("CellPositionEvent: "));
        stringBuffer.append(JR_lit("\nGeographicMapCellPosition: "));
        jtemp2 = StringUtil_getInstance();
        stringBuffer.append(jtemp2.toString1(this.getGeographicMapCellPosition()));
        return stringBuffer.toString();
   }
};


void GeographicMapCellPositionEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


