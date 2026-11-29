/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

public class GeographicMapCellHistoryProgressBase : JObject
{
public:
   GeographicMapCellHistoryProgressBase jinit_GeographicMapCellHistoryProgressBase_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void init()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isAnyProgress()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

GeographicMapCellHistoryProgressBase GeographicMapCellHistoryProgressBase_instance;

void GeographicMapCellHistoryProgressBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GeographicMapCellHistoryProgressBase_instance = (GeographicMapCellHistoryProgressBase { }).jinit_GeographicMapCellHistoryProgressBase_0();
}

GeographicMapCellHistoryProgressBase GeographicMapCellHistoryProgressBase_getInstance()
{
        return (GeographicMapCellHistoryProgressBase_jclinit(), GeographicMapCellHistoryProgressBase_instance);
}


