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
// package org.allbinary.logic.communication.sql
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"
import "CommonStrings"
import "CommonSeps"
import "SqlStrings"
import "AbSqlTable"
import "StringMaker"
import "Portion"

public class AbSqlTableUtil : JObject
{
public:
   JString TABLE_LABEL;
   StringUtil stringUtil;
   CommonStrings commonStrings;
   CommonSeps commonSeps;
   SqlStrings sqlStrings;

   void jfields_AbSqlTableUtil()
   {
    this.TABLE_LABEL = JR_lit("Table: ");
    this.stringUtil = StringUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.commonSeps = CommonSeps_getInstance();
    this.sqlStrings = SqlStrings_getInstance();
   }

   AbSqlTableUtil jinit_AbSqlTableUtil_0()
   {
      jinit_JObject_0();
      jfields_AbSqlTableUtil();
      return this;
   }
   virtual JString backupTable(AbSqlTable abSqlTable)
   {
        JString tableName;
        tableName = abSqlTable.getTableName();
        return JR_concat(JR_ofString(JR_concat(JR_ofString(this.TABLE_LABEL), JR_ofString(tableName))), JR_ofString(JR_lit(" Backup Failed")));
   }
   virtual JString restoreTable(AbSqlTable abSqlTable, Portion portion)
   {
        JString tableName;
        StringMaker stringBuffer;
        tableName = abSqlTable.getTableName();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.TABLE_LABEL);
        stringBuffer.append(tableName);
        stringBuffer.append(JR_lit(" Restoration Failed"));
        return stringBuffer.toString();
   }
};

AbSqlTableUtil AbSqlTableUtil_instance;

void AbSqlTableUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbSqlTableUtil_instance = (AbSqlTableUtil { }).jinit_AbSqlTableUtil_0();
}

AbSqlTableUtil AbSqlTableUtil_getInstance()
{
        return (AbSqlTableUtil_jclinit(), AbSqlTableUtil_instance);
}


