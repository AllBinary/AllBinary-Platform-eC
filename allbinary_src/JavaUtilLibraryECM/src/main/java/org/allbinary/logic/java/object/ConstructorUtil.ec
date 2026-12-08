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
import "Constructor"
import "CommonSeps"

public class ConstructorUtil : JObject
{
public:
   ConstructorUtil jinit_ConstructorUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void ConstructorUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString ConstructorUtil_viewAll(JClass myClass, JString lineBreak)
{
        StringMaker stringBuffer;
        Constructor * constructor;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        constructor = myClass.getConstructors();
        stringBuffer.append(JR_lit("Constructors: "));
        stringBuffer.append(lineBreak);
        { int index; for (index = 0; index < JR_len(constructor); index++) {
            stringBuffer.append(ConstructorUtil_view(constructor[index], lineBreak));
        } }
        return stringBuffer.toString();
}

JString ConstructorUtil_view(Constructor constructor, JString lineBreak)
{
      JClass jtemp1;
        if (constructor != null) {
            CommonSeps commonSeps;
            StringMaker stringBuffer;
            JClass * classes;
            commonSeps = CommonSeps_getInstance();
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(constructor.getName());
            classes = constructor.getParameterTypes();
            { int index; for (index = 0; index < JR_len(classes); index++) {
                stringBuffer.append(commonSeps.SPACE);
                jtemp1 = classes[index];
                stringBuffer.append(jtemp1.getName());
                stringBuffer.append(commonSeps.COLON);
                stringBuffer.appendint(index);
            } }
            stringBuffer.append(lineBreak);
            return stringBuffer.toString();
        } else {
            return JR_lit("Constructor Null");
        }
}


