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

public class TransformInfoData : JObject
{
public:
   JString PARENT;
   JString MAPPED;
   JString NAME;
   JString DESCRIPTION;
   JString CATEGORY;
   JString OBJECTFILENAME;
   JString OBJECT;
   JString OBJECTCONFIGFILENAME;
   JString OBJECTCONFIG;
   JString TEMPLATEFILENAME;
   JString TEMPLATE;
   JString DATAFILENAME;
   JString DATA;
   JString LABEL;
   JString OWNER;
   JString PARTIAL;

   void jfields_TransformInfoData()
   {
    this.PARENT = JR_lit("TRANSFORM_INFO_PARENT");
    this.MAPPED = JR_lit("TRANSFORM_INFO_MAPPED");
    this.NAME = JR_lit("TRANSFORM_INFO_NAME");
    this.DESCRIPTION = JR_lit("TRANSFORM_INFO_DESCRIPTION");
    this.CATEGORY = JR_lit("TRANSFORM_INFO_CATEGORY");
    this.OBJECTFILENAME = JR_lit("TRANSFORM_INFO_OBJECTFILENAME");
    this.OBJECT = JR_lit("TRANSFORM_INFO_OBJECT");
    this.OBJECTCONFIGFILENAME = JR_lit("TRANSFORM_INFO_OBJECTCONFIGFILENAME");
    this.OBJECTCONFIG = JR_lit("TRANSFORM_INFO_OBJECTCONFIG");
    this.TEMPLATEFILENAME = JR_lit("TRANSFORM_INFO_TEMPLATEFILENAME");
    this.TEMPLATE = JR_lit("TRANSFORM_INFO_TEMPLATE");
    this.DATAFILENAME = JR_lit("TRANSFORM_INFO_DATAFILENAME");
    this.DATA = JR_lit("TRANSFORM_INFO_DATA");
    this.LABEL = JR_lit("TRANSFORM_INFO_LABEL");
    this.OWNER = JR_concat(JR_ofString(JR_lit("OWNER_")), JR_ofString(this.NAME));
    this.PARTIAL = JR_concat(JR_ofString(JR_lit("PARTIAL_")), JR_ofString(this.NAME));
   }
   TransformInfoData jinit_TransformInfoData_0()
   {
      jinit_JObject_0();
      jfields_TransformInfoData();
      {
      }
      return this;
   }
};

TransformInfoData TransformInfoData_instance;

void TransformInfoData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformInfoData_instance = (TransformInfoData { }).jinit_TransformInfoData_0();
}

TransformInfoData TransformInfoData_getInstance()
{
        return (TransformInfoData_jclinit(), TransformInfoData_instance);
}


