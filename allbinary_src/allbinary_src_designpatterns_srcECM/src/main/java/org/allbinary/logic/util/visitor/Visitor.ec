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
// package org.allbinary.logic.util.visitor
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "VisitorInterface"
import "NullUtil"

public class Visitor : JObject
{
public:
   NullUtil nullUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "VisitorInterface") || JObject::jimplements(jname);
   }

   void jfields_Visitor()
   {
    this.nullUtil = NullUtil_getInstance();
   }

   Visitor jinit_Visitor_0()
   {
      jinit_JObject_0();
      jfields_Visitor();
      return this;
   }
   virtual JObject visit(JObject anyType)
   {
        return this.nullUtil.NULL_OBJECT;
   }
};

Visitor Visitor_instance;

void Visitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   Visitor_instance = (Visitor { }).jinit_Visitor_0();
}

Visitor Visitor_getInstance()
{
        return (Visitor_jclinit(), Visitor_instance);
}


