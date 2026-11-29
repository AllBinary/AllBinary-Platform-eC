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

public class TransformInfoProperties : JObject
{
public:
   JString name;
   JString label;
   JString description;
   JString objectFileName;
   JString objectConfigFileName;
   JString templateFileName;
   TransformInfoProperties jinit_TransformInfoProperties_6(JString name, JString label, JString description, JString objectFileName, JString objectConfigFileName, JString templateFileName)
   {
      jinit_JObject_0();
      {
        this.name = name;
        this.label = label;
        this.description = description;
        this.objectFileName = objectFileName;
        this.templateFileName = templateFileName;
        this.objectConfigFileName = objectConfigFileName;
      }
      return this;
   }
   virtual void setName(JString value)
   {
        this.name = value;
   }
   virtual void setDescription(JString value)
   {
        this.description = value;
   }
   virtual void setViewFile(JString value)
   {
        this.objectFileName = value;
   }
   virtual void setTemplateFile(JString value)
   {
        this.templateFileName = value;
   }
   virtual void setObjectConfigFile(JString value)
   {
        this.objectConfigFileName = value;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JString getLabel()
   {
        return this.label;
   }
   virtual JString getDescription()
   {
        return this.description;
   }
   virtual JString getViewFile()
   {
        return this.objectFileName;
   }
   virtual JString getTemplateFile()
   {
        return this.templateFileName;
   }
   virtual JString getObjectConfigFile()
   {
        return this.objectConfigFileName;
   }
};


void TransformInfoProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


