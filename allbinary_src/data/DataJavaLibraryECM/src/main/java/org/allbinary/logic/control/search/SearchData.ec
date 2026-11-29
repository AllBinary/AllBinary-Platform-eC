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
// package org.allbinary.logic.control.search
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class SearchData : JObject
{
public:
   SearchData jinit_SearchData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString SearchData_TOTAL_NUMBER_PAGES;
JString SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE;
JString SearchData_TOTAL_NUMBER_ITEMS;
int SearchData_DEFAULT_PAGE_LENGTH = 10;
JString SearchData_GENERATESTATICPAGES;
JString SearchData_SEARCHBYSUMMARY;
JString SearchData_SEARCHBYDESCRIPTION;
JString SearchData_SEARCHBYCATEGORY;
JString SearchData_SEARCHCATEGORIES;
JString SearchData_FILENAME;
JString SearchData_COLUMNNAME;
JString SearchData_COLUMNVALUE;
JString SearchData_PARAMS;
JString SearchData_LENGTH;
JString SearchData_ORDER;
JString SearchData_PAGE;
JString SearchData_FIELDS;
JString SearchData_FIELD;
JString SearchData_SORTBY;
JString SearchData_TYPE;
JString SearchData_PAGE_INFO;
JString SearchData_SEARCH;
JString SearchData_MAKEPUBLIC;

void SearchData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SearchData_TOTAL_NUMBER_PAGES = JR_lit("SEARCHDATA_TOTALNUMBEROFPAGES");
   
   SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE = JR_lit("SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE");
   
   SearchData_TOTAL_NUMBER_ITEMS = JR_lit("SEARCHDATA_TOTALNUMBEROFITEMS");
   
   SearchData_GENERATESTATICPAGES = JR_lit("Generate Static Pages");
   
   SearchData_SEARCHBYSUMMARY = JR_lit("Search By Summary");
   
   SearchData_SEARCHBYDESCRIPTION = JR_lit("Search By Description");
   
   SearchData_SEARCHBYCATEGORY = JR_lit("Search By Category");
   
   SearchData_SEARCHCATEGORIES = JR_lit("Search Categories");
   
   SearchData_FILENAME = JR_lit("SEARCHDATA_BASEFILENAME");
   
   SearchData_COLUMNNAME = JR_lit("COLUMN_NAME");
   
   SearchData_COLUMNVALUE = JR_lit("COLUMN_VALUE");
   
   SearchData_PARAMS = JR_lit("SEARCHDATA_PARAMS");
   
   SearchData_LENGTH = JR_lit("SEARCHDATA_LENGTH");
   
   SearchData_ORDER = JR_lit("SEARCHDATA_ORDER");
   
   SearchData_PAGE = JR_lit("SEARCHDATA_PAGE");
   
   SearchData_FIELDS = JR_lit("SEARCHDATA_FIELDS");
   
   SearchData_FIELD = JR_lit("SEARCHDATA_FIELD");
   
   SearchData_SORTBY = JR_lit("SEARCHDATA_SORTBY");
   
   SearchData_TYPE = JR_lit("SEARCHDATA_TYPE");
   
   SearchData_PAGE_INFO = JR_lit("pageInfo");
   
   SearchData_SEARCH = JR_lit("search");
   
   SearchData_MAKEPUBLIC = JR_lit("Make Public");
}


