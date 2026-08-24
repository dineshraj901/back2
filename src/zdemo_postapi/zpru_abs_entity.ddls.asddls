@EndUserText.label: 'Abstract Entity Parent API'
define root abstract entity ZPRU_ABS_ENTITY
  
{
    ABSTRACTENTITYNAME : char40;
    SURNAME : char40;
    AGE : int4;
    EMAIL : char40;
    
  //  CHILD : composition [ * ] of zpru_abs_child;
  //  CHILD_2: composition [ * ] of zpru_abs_child_2;
    
}
