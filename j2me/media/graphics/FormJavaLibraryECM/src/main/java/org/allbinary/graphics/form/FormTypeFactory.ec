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
// package org.allbinary.graphics.form
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "FormType"
import "StringUtil"
import "DisplayInfoSingleton"

public class FormTypeFactory : JObject
{
public:
   JString UNK;
   FormType NULL_FORM_TYPE;
   FormType TEMP_HORIZONTAL_FORM;
   FormType HORIZONTAL_FORM;
   FormType VERTICAL_CENTER_FORM;

   void jfields_FormTypeFactory()
   {
      StringUtil jtemp1;
    this.UNK = JR_lit("Unknown FormType");
    jtemp1 = StringUtil_getInstance();
    this.NULL_FORM_TYPE = (FormType { }).jinit_FormType_1(jtemp1.NULL_STRING);
    this.TEMP_HORIZONTAL_FORM = (FormType { }).jinit_FormType_1(JR_lit("TempHorizontal"));
    this.HORIZONTAL_FORM = (FormType { }).jinit_FormType_1(JR_lit("Horizontal"));
    this.VERTICAL_CENTER_FORM = (FormType { }).jinit_FormType_1(JR_lit("Vertical"));
   }

   FormTypeFactory jinit_FormTypeFactory_0()
   {
      jinit_JObject_0();
      jfields_FormTypeFactory();
      return this;
   }
   virtual FormType getFormType()
   {
        DisplayInfoSingleton displayInfo;
        FormType formType;
        displayInfo = DisplayInfoSingleton_getInstance();
        formType = null;
        if (displayInfo.isPortrait()) {
            formType = this.VERTICAL_CENTER_FORM;
        } else {
            formType = this.HORIZONTAL_FORM;
        }
        return formType;
   }
};

FormTypeFactory FormTypeFactory_instance;

void FormTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FormTypeFactory_instance = (FormTypeFactory { }).jinit_FormTypeFactory_0();
}

FormTypeFactory FormTypeFactory_getInstance()
{
        return (FormTypeFactory_jclinit(), FormTypeFactory_instance);
}


