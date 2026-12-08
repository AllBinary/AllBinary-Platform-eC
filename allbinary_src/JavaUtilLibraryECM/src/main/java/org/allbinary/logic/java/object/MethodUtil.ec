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
// package org.allbinary.logic.java.anyType
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"
import "Method"
import "ParamsUtil"

public class MethodUtil : JObject
{
public:
   MethodUtil jinit_MethodUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void MethodUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString MethodUtil_viewAll(JClass myClass, JString lineBreak)
{
      Type jtemp1;
      Method jtemp2;
      Method jtemp3;
      Method jtemp4;
        StringMaker stringBuffer;
        Method * method;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        method = myClass.getMethods();
        stringBuffer.append(JR_lit("Methods: "));
        stringBuffer.append(lineBreak);
        { int index; for (index = 0; index < JR_len(method); index++) {
            jtemp2 = method[index];
            jtemp1 = jtemp2.getReturnType();
            stringBuffer.append(jtemp1.getName());
            stringBuffer.append(JR_lit(" "));
            jtemp3 = method[index];
            stringBuffer.append(jtemp3.getName());
            stringBuffer.append(JR_lit("("));
            jtemp4 = method[index];
            ParamsUtil_viewParams(jtemp4.getParameterTypes());
            stringBuffer.append(JR_lit(")"));
            stringBuffer.append(lineBreak);
        } }
        return stringBuffer.toString();
}


