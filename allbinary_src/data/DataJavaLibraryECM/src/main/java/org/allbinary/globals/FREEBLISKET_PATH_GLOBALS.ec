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
// package org.allbinary.globals
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbPathData"
import "PATH_GLOBALS"
import "StringMaker"

public class FREEBLISKET_PATH_GLOBALS : JObject
{
public:
   JString INSTALLPATH;
   JString XSLPATH;
   JString TEMPLATEPATH;
   JString STYLEPATH;
   JString THEMEPATH;
   JString DBINITPATH;
   JString LINEDATAPATH;
   JString CONFIGURATIONPATH;
   JString USERCONFIGURATIONPATH;
   JString CONTEXTCONFIGURATIONPATH;
   JString LICENSEERRORPAGE;
   JString ERRORPAGE;

   void jfields_FREEBLISKET_PATH_GLOBALS()
   {
      AbPathData jtemp1;
      AbPathData jtemp2;
      AbPathData jtemp3;
      PATH_GLOBALS jtemp4;
      AbPathData jtemp5;
      PATH_GLOBALS jtemp6;
      AbPathData jtemp7;
    jtemp1 = AbPathData_getInstance();
    this.TEMPLATEPATH = JR_concat(JR_ofString(JR_lit("template")), JR_ofString(jtemp1.SEPARATOR));
    jtemp2 = AbPathData_getInstance();
    this.STYLEPATH = JR_concat(JR_ofString(JR_concat(JR_ofString(this.TEMPLATEPATH), JR_ofString(JR_lit("style")))), JR_ofString(jtemp2.SEPARATOR));
    jtemp3 = AbPathData_getInstance();
    this.THEMEPATH = JR_concat(JR_ofString(JR_concat(JR_ofString(this.STYLEPATH), JR_ofString(JR_lit("theme")))), JR_ofString(jtemp3.SEPARATOR));
    jtemp4 = PATH_GLOBALS_getInstance();
    jtemp5 = AbPathData_getInstance();
    this.DBINITPATH = JR_concat(JR_ofString(JR_concat(JR_ofString(jtemp4.INIT_PATH), JR_ofString(JR_lit("db")))), JR_ofString(jtemp5.SEPARATOR));
    jtemp6 = PATH_GLOBALS_getInstance();
    jtemp7 = AbPathData_getInstance();
    this.LINEDATAPATH = JR_concat(JR_ofString(JR_concat(JR_ofString(jtemp6.INIT_PATH), JR_ofString(JR_lit("lineData")))), JR_ofString(jtemp7.SEPARATOR));
    this.LICENSEERRORPAGE = JR_lit("LicensingError.jsp");
    this.ERRORPAGE = JR_lit("Error.jsp");
   }
   FREEBLISKET_PATH_GLOBALS jinit_FREEBLISKET_PATH_GLOBALS_0()
   {
      AbPathData jtemp8;
      PATH_GLOBALS jtemp9;
      AbPathData jtemp10;
      AbPathData jtemp11;
      AbPathData jtemp12;
      AbPathData jtemp13;
      jinit_JObject_0();
      jfields_FREEBLISKET_PATH_GLOBALS();
      {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("install"));
        jtemp8 = AbPathData_getInstance();
        stringBuffer.append(jtemp8.SEPARATOR);
        this.INSTALLPATH = stringBuffer.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        jtemp9 = PATH_GLOBALS_getInstance();
        stringBuffer.append(jtemp9.INIT_PATH);
        stringBuffer.append(JR_lit("views"));
        jtemp10 = AbPathData_getInstance();
        stringBuffer.append(jtemp10.SEPARATOR);
        this.XSLPATH = stringBuffer.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(this.XSLPATH);
        stringBuffer.append(JR_lit("configuration"));
        jtemp11 = AbPathData_getInstance();
        stringBuffer.append(jtemp11.SEPARATOR);
        this.CONFIGURATIONPATH = stringBuffer.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(this.CONFIGURATIONPATH);
        stringBuffer.append(JR_lit("user"));
        jtemp12 = AbPathData_getInstance();
        stringBuffer.append(jtemp12.SEPARATOR);
        this.USERCONFIGURATIONPATH = stringBuffer.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(this.CONFIGURATIONPATH);
        stringBuffer.append(JR_lit("context"));
        jtemp13 = AbPathData_getInstance();
        stringBuffer.append(jtemp13.SEPARATOR);
        this.CONTEXTCONFIGURATIONPATH = stringBuffer.toString();
        stringBuffer.delete_(0, stringBuffer.length());
      }
      return this;
   }
};

FREEBLISKET_PATH_GLOBALS FREEBLISKET_PATH_GLOBALS_instance;

void FREEBLISKET_PATH_GLOBALS_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FREEBLISKET_PATH_GLOBALS_instance = (FREEBLISKET_PATH_GLOBALS { }).jinit_FREEBLISKET_PATH_GLOBALS_0();
}

FREEBLISKET_PATH_GLOBALS FREEBLISKET_PATH_GLOBALS_getInstance()
{
        return (FREEBLISKET_PATH_GLOBALS_jclinit(), FREEBLISKET_PATH_GLOBALS_instance);
}


