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
// package org.allbinary.business.installer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"

public class InitializerData : JObject
{
public:
   JString DBUSER;
   JString DBPASSWORD;
   JString ADMINJDBCDRIVER;
   JString ADMINSCHEMA;
   JString ADMINSERVER;
   JString ADMINPORT;
   JString CUSTOMERJDBCDRIVER;
   JString CUSTOMERNAME;
   JString CUSTOMERUSERNAME;
   JString CUSTOMERPASSWORD;
   JString CUSTOMERSCHEMA;
   JString CUSTOMERSERVER;
   JString CUSTOMERPORT;
   JString HISTORYJDBCDRIVER;
   JString HISTORYNAME;
   JString HISTORYUSERNAME;
   JString HISTORYPASSWORD;
   JString HISTORYSCHEMA;
   JString HISTORYSERVER;
   JString HISTORYPORT;
   JString LOGJDBCDRIVER;
   JString LOGNAME;
   JString LOGUSERNAME;
   JString LOGPASSWORD;
   JString LOGSCHEMA;
   JString LOGSERVER;
   JString LOGPORT;
   JString INVENTORYJDBCDRIVER;
   JString INVENTORYNAME;
   JString INVENTORYUSERNAME;
   JString INVENTORYPASSWORD;
   JString INVENTORYSCHEMA;
   JString INVENTORYSERVER;
   JString INVENTORYPORT;
   JString STATICPAGESJDBCDRIVER;
   JString STATICPAGESNAME;
   JString STATICPAGESUSERNAME;
   JString STATICPAGESPASSWORD;
   JString STATICPAGESSCHEMA;
   JString STATICPAGESSERVER;
   JString STATICPAGESPORT;

   void jfields_InitializerData()
   {
    this.DBUSER = JR_lit("DBUSER");
    this.DBPASSWORD = JR_lit("DBPASSWORD");
    this.ADMINJDBCDRIVER = JR_lit("ADMIN_JDBCDRIVER");
    this.ADMINSCHEMA = JR_lit("ADMINSCHEMA");
    this.ADMINSERVER = JR_lit("ADMINSERVER");
    this.ADMINPORT = JR_lit("ADMINPORT");
    this.CUSTOMERJDBCDRIVER = JR_lit("CUSTOMER_JDBCDRIVER");
    this.CUSTOMERNAME = JR_lit("CUSTOMERNAME");
    this.CUSTOMERUSERNAME = JR_lit("CUSTOMERUSERNAME");
    this.CUSTOMERPASSWORD = JR_lit("CUSTOMERPASSWORD");
    this.CUSTOMERSCHEMA = JR_lit("CUSTOMERSCHEMA");
    this.CUSTOMERSERVER = JR_lit("CUSTOMERSERVER");
    this.CUSTOMERPORT = JR_lit("CUSTOMERPORT");
    this.HISTORYJDBCDRIVER = JR_lit("HISTORY_JDBCDRIVER");
    this.HISTORYNAME = JR_lit("HISTORYNAME");
    this.HISTORYUSERNAME = JR_lit("HISTORYUSERNAME");
    this.HISTORYPASSWORD = JR_lit("HISTORYPASSWORD");
    this.HISTORYSCHEMA = JR_lit("HISTORYSCHEMA");
    this.HISTORYSERVER = JR_lit("HISTORYSERVER");
    this.HISTORYPORT = JR_lit("HISTORYPORT");
    this.LOGJDBCDRIVER = JR_lit("LOG_JDBCDRIVER");
    this.LOGNAME = JR_lit("LOGNAME");
    this.LOGUSERNAME = JR_lit("LOGUSERNAME");
    this.LOGPASSWORD = JR_lit("LOGPASSWORD");
    this.LOGSCHEMA = JR_lit("LOGSCHEMA");
    this.LOGSERVER = JR_lit("LOGSERVER");
    this.LOGPORT = JR_lit("LOGPORT");
    this.INVENTORYJDBCDRIVER = JR_lit("INVENTORY_JDBCDRIVER");
    this.INVENTORYNAME = JR_lit("INVENTORYNAME");
    this.INVENTORYUSERNAME = JR_lit("INVENTORYUSERNAME");
    this.INVENTORYPASSWORD = JR_lit("INVENTORYPASSWORD");
    this.INVENTORYSCHEMA = JR_lit("INVENTORYSCHEMA");
    this.INVENTORYSERVER = JR_lit("INVENTORYSERVER");
    this.INVENTORYPORT = JR_lit("INVENTORYPORT");
    this.STATICPAGESJDBCDRIVER = JR_lit("STATICPAGES_JDBCDRIVER");
    this.STATICPAGESNAME = JR_lit("STATICPAGESNAME");
    this.STATICPAGESUSERNAME = JR_lit("STATICPAGESUSERNAME");
    this.STATICPAGESPASSWORD = JR_lit("STATICPAGESPASSWORD");
    this.STATICPAGESSCHEMA = JR_lit("STATICPAGESSCHEMA");
    this.STATICPAGESSERVER = JR_lit("STATICPAGESSERVER");
    this.STATICPAGESPORT = JR_lit("STATICPAGESPORT");
   }

   InitializerData jinit_InitializerData_0()
   {
      jinit_JObject_0();
      jfields_InitializerData();
      return this;
   }
   virtual JString getJdbcDriverSolutionInfo()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>"));
        stringBuffer.append(JR_lit("1. A JDBC driver you specified is not in your classpath.<br/>"));
        stringBuffer.append(JR_lit("Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>"));
        stringBuffer.append(JR_lit("Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>"));
        stringBuffer.append(JR_lit("Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>"));
        stringBuffer.append(JR_lit("2. The JDBC driver you specified does not exit.<br/>"));
        stringBuffer.append(JR_lit("Solution: Get a JDBC driver. <br/>"));
        stringBuffer.append(JR_lit("3. The JDBC driver you specified is not valid.<br/>"));
        stringBuffer.append(JR_lit("Solution: Use a valid JDBC driver.<p/>"));
        return stringBuffer.toString();
   }
};

InitializerData InitializerData_instance;

void InitializerData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InitializerData_instance = (InitializerData { }).jinit_InitializerData_0();
}

InitializerData InitializerData_getInstance()
{
        return (InitializerData_jclinit(), InitializerData_instance);
}


