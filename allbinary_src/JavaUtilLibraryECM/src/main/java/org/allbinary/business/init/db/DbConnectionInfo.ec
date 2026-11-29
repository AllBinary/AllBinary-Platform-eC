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
// package org.allbinary.business.init.db
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DatabaseConnectionInfoInterface"
import "StringMaker"
import "CommonSeps"
import "AbPathData"

public class DbConnectionInfo : JObject
{
public:
   JString jdbcDriver;
   JString name;
   JString userName;
   JString password;
   JString schema;
   JString server;
   JString port;
   JString url;
   JString host;
   JString SCHEMA_SEP;
   JString USER_NAME_KEY;
   JString PASSWORD_KEY;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DatabaseConnectionInfoInterface") || JObject::jimplements(jname);
   }

   void jfields_DbConnectionInfo()
   {
    this.SCHEMA_SEP = JR_lit("://");
    this.USER_NAME_KEY = JR_lit("?user=");
    this.PASSWORD_KEY = JR_lit("&password=");
   }
   DbConnectionInfo jinit_DbConnectionInfo_0()
   {
      jinit_JObject_0();
      jfields_DbConnectionInfo();
      {
      }
      return this;
   }
   void updateUrl()
   {
        StringMaker stringBuffer;
        this.updateHost();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.getHost());
        stringBuffer.append(this.getName());
        stringBuffer.append(this.getUserNameKey());
        stringBuffer.append(this.getUserName());
        stringBuffer.append(this.getPasswordKey());
        stringBuffer.append(this.getPassword());
        this.url = stringBuffer.toString();
   }
   virtual JString getUrl()
   {
        return this.url;
   }
   virtual JString getJdbcDriver()
   {
        return this.jdbcDriver;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JString getUserName()
   {
        return this.userName;
   }
   virtual JString getPassword()
   {
        return this.password;
   }
   void updateHost()
   {
      JString jtemp1;
      CommonSeps jtemp2;
      AbPathData jtemp3;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.getSchema());
        stringBuffer.append(this.SCHEMA_SEP);
        stringBuffer.append(this.getServer());
        jtemp1 = this.getPort();
        if (this.getPort() != null && jtemp1.length() > 1) {
            jtemp2 = CommonSeps_getInstance();
            stringBuffer.append(jtemp2.COLON);
            stringBuffer.append(this.getPort());
        }
        jtemp3 = AbPathData_getInstance();
        stringBuffer.append(jtemp3.SEPARATOR);
        this.host = stringBuffer.toString();
   }
   virtual JString getHost()
   {
        return this.host;
   }
   virtual JString getSchema()
   {
        return this.schema;
   }
   virtual JString getServer()
   {
        return this.server;
   }
   virtual JString getPort()
   {
        return this.port;
   }
   virtual void setJdbcDriver(JString value)
   {
        this.jdbcDriver = value;
   }
   virtual void setName(JString value)
   {
        this.name = value;
        this.updateUrl();
   }
   virtual void setUserName(JString value)
   {
        this.userName = value;
        this.updateUrl();
   }
   virtual void setPassword(JString value)
   {
        this.password = value;
        this.updateUrl();
   }
   virtual void setSchema(JString value)
   {
        this.schema = value;
        this.updateUrl();
   }
   virtual void setServer(JString value)
   {
        this.server = value;
        this.updateUrl();
   }
   virtual void setPort(JString value)
   {
        this.port = value;
        this.updateUrl();
   }
   virtual JString getUserNameKey()
   {
        return this.USER_NAME_KEY;
   }
   virtual JString getPasswordKey()
   {
        return this.PASSWORD_KEY;
   }
};


void DbConnectionInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


