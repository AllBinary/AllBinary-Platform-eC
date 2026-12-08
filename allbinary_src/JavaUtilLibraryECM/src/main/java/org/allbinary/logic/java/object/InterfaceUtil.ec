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
import "CommonSeps"

public class InterfaceUtil : JObject
{
public:
   InterfaceUtil jinit_InterfaceUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void InterfaceUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString InterfaceUtil_viewAll(JClass myClass, JString lineBreak)
{
      JClass jtemp1;
        StringMaker stringBuffer;
        JClass * interfaces;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        interfaces = myClass.getInterfaces();
        stringBuffer.append(lineBreak);
        stringBuffer.append(JR_lit("Interfaces: "));
        stringBuffer.append(lineBreak);
        { int index; for (index = 0; index < JR_len(interfaces); index++) {
            stringBuffer.append(JR_lit("Interface: "));
            jtemp1 = interfaces[index];
            stringBuffer.append(jtemp1.getName());
            stringBuffer.append(lineBreak);
        } }
        return stringBuffer.toString();
}

JClass InterfaceUtil_getClass(JString interfaceName, JClass * interfaces)
{
      JClass jtemp3;
        if (interfaceName != null && interfaces != null && JR_len(interfaces) > 0) {
            { int index; for (index = 0; index < JR_len(interfaces); index++) {
                jtemp3 = interfaces[index];
                
                if (jtemp3.getName().indexOf_1(interfaceName) >= 0) {
                    return interfaces[index];
                }
            } }
        }
        return null;
}

bool InterfaceUtil_isImplemented_2_ClassObject(JClass clazz, JObject anyType)
{
      JClass jtemp6;
        JClass * classes;
        
        classes = JR_getClass(anyType).getInterfaces();
        { int index; for (index = 0; index < JR_len(classes); index++) {
            jtemp6 = classes[index];
            
            if (clazz.getName().compareTo(jtemp6.getName()) == 0) {
                return true;
            }
        } }
        return false;
}

bool InterfaceUtil_isImplemented_2_StringObject(JString className, JObject anyType)
{
      JClass jtemp9;
        JClass * classes;
        
        classes = JR_getClass(anyType).getInterfaces();
        { int index; for (index = 0; index < JR_len(classes); index++) {
            jtemp9 = classes[index];
            
            if (jtemp9.getName().indexOf_1(className) == 0) {
                return true;
            }
        } }
        return false;
}

JString InterfaceUtil_isImplementedView(JClass clazz, JObject anyType)
{
      JClass jtemp11;
      JClass jtemp12;
      CommonSeps jtemp13;
        StringMaker stringBuffer;
        JClass * classes;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        
        classes = JR_getClass(anyType).getInterfaces();
        stringBuffer.append(JR_lit("isImplementedView: \n"));
        { int index; for (index = 0; index < JR_len(classes); index++) {
            stringBuffer.append(clazz.getName());
            stringBuffer.append(JR_lit(" should be = "));
            jtemp11 = classes[index];
            stringBuffer.append(jtemp11.getName());
            jtemp12 = classes[index];
            stringBuffer.append(jtemp12.getName());
            jtemp13 = CommonSeps_getInstance();
            stringBuffer.append(jtemp13.NEW_LINE);
        } }
        return stringBuffer.toString();
}


