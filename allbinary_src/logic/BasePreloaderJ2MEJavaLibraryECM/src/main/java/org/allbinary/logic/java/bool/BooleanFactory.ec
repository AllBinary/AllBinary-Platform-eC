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
// package org.allbinary.logic.java.bool
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class BooleanFactory : JObject
{
public:
   Boolean TRUE;
   Boolean FALSE;
   JString TRUE_STRING;
   JString FALSE_STRING;
   JString YES;
   JString NO;

   void jfields_BooleanFactory()
   {
    this.TRUE = (Boolean { }).jinit_Boolean_1(true);
    this.FALSE = (Boolean { }).jinit_Boolean_1(false);
    this.TRUE_STRING = this.TRUE.toString();
    this.FALSE_STRING = this.FALSE.toString();
    this.YES = JR_lit("yes");
    this.NO = JR_lit("no");
   }

   BooleanFactory jinit_BooleanFactory_0()
   {
      jinit_JObject_0();
      jfields_BooleanFactory();
      return this;
   }
   virtual JString toStringb(bool bool_)
   {
        if (bool_) {
            return this.TRUE_STRING;
        } else {
            return this.FALSE_STRING;
        }
   }
};

BooleanFactory BooleanFactory_instance;

void BooleanFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BooleanFactory_instance = (BooleanFactory { }).jinit_BooleanFactory_0();
}

BooleanFactory BooleanFactory_getInstance()
{
        return (BooleanFactory_jclinit(), BooleanFactory_instance);
}


