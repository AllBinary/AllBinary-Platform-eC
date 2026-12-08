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
// package org.allbinary.logic.java.anyType.clazz
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"
import "InterfaceUtil"
import "ConstructorUtil"
import "MethodUtil"

public class ClassUtil : JObject
{
public:
   ClassUtil jinit_ClassUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void ClassUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString ClassUtil_viewAll_2_ObjectString(JObject anyType, JString lineBreak)
{
        if (anyType != null) {
            return ClassUtil_viewAll_2_ObjectString(JR_getClass(anyType), lineBreak);
        } else {
            return JR_lit("Object Null");
        }
}

JString ClassUtil_viewAll_2_ClassString(JClass myClass, JString lineBreak)
{
      JClass jtemp1;
        if (myClass != null) {
            StringMaker stringBuffer;
            JClass * classes;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            classes = myClass.getClasses();
            stringBuffer.append(lineBreak);
            stringBuffer.append(JR_lit("Class: "));
            stringBuffer.append(myClass.getName());
            stringBuffer.append(JR_lit(" uses "));
            stringBuffer.appendint(JR_len(classes));
            stringBuffer.append(JR_lit(" other classes"));
            stringBuffer.append(lineBreak);
            stringBuffer.append(lineBreak);
            stringBuffer.append(JR_lit("Classes: "));
            stringBuffer.append(lineBreak);
            { int index; for (index = 0; index < JR_len(classes); index++) {
                stringBuffer.append(JR_lit("Class: "));
                jtemp1 = classes[index];
                stringBuffer.append(jtemp1.getName());
                stringBuffer.append(lineBreak);
            } }
            stringBuffer.append(InterfaceUtil_viewAll(myClass, lineBreak));
            stringBuffer.append(lineBreak);
            stringBuffer.append(ConstructorUtil_viewAll(myClass, lineBreak));
            stringBuffer.append(lineBreak);
            stringBuffer.append(MethodUtil_viewAll(myClass, lineBreak));
            return stringBuffer.toString();
        } else {
            return JR_lit("Class Null");
        }
}


