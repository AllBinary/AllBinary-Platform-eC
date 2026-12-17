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
// package org.allbinary.media.graphics.geography.map
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "GeographicMapCellType"

public class GeographicMapCellTypeFactory : JObject
{
public:
   LogUtil logUtil;
   GeographicMapCellType * geographicMapCellTypeArray;

   void jfields_GeographicMapCellTypeFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.geographicMapCellTypeArray = ((GeographicMapCellType *) JR_newArray(sizeof(GeographicMapCellType), 512));
   }

   GeographicMapCellTypeFactory jinit_GeographicMapCellTypeFactory_0()
   {
      jinit_JObject_0();
      jfields_GeographicMapCellTypeFactory();
      return this;
   }
   virtual GeographicMapCellType get_(int type)
   {
        return this.geographicMapCellTypeArray[JR_index((void *)(this.geographicMapCellTypeArray), type)];
   }
   virtual GeographicMapCellType * getGeographicMapCellTypeArray()
   {
        return this.geographicMapCellTypeArray;
   }
   virtual int getStartType()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getEndType()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getEmptyType()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isPath(GeographicMapCellType cellType)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

GeographicMapCellTypeFactory GeographicMapCellTypeFactory_instance;

void GeographicMapCellTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GeographicMapCellTypeFactory_instance = (GeographicMapCellTypeFactory { }).jinit_GeographicMapCellTypeFactory_0();
}

GeographicMapCellTypeFactory GeographicMapCellTypeFactory_getInstance()
{
        return (GeographicMapCellTypeFactory_jclinit(), GeographicMapCellTypeFactory_instance);
}


