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
// package org.allbinary.logic.visual.transform.info
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class TransformInfosData : JObject
{
public:
   JString NAME;
   JString GROUP;
   JString ALL;
   JString PREVIEW;
   JString SMALL_PREVIEW;

   void jfields_TransformInfosData()
   {
    this.NAME = JR_lit("TRANSFORM_INFOS_NAME");
    this.GROUP = JR_lit("TRANSFORM_INFOS_GROUP");
    this.ALL = JR_lit("TRANSFORM_INFOS_ALL");
    this.PREVIEW = JR_lit("TRANSFORM_INFOS_PREVIEW");
    this.SMALL_PREVIEW = JR_lit("TRANSFORM_INFOS_SMALL_PREVIEW");
   }
   TransformInfosData jinit_TransformInfosData_0()
   {
      jinit_JObject_0();
      jfields_TransformInfosData();
      {
      }
      return this;
   }
};

TransformInfosData TransformInfosData_instance;

void TransformInfosData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformInfosData_instance = (TransformInfosData { }).jinit_TransformInfosData_0();
}

TransformInfosData TransformInfosData_getInstance()
{
        return (TransformInfosData_jclinit(), TransformInfosData_instance);
}


