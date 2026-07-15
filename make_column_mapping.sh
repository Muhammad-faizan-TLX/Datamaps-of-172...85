echo "$1" >> column_file_mapping.txt
cat $1.xml | grep DIS=\"true\" | while read -r line
do 
name=$(echo $line | grep -Eo 'name="[A-Za-z_0-9]+"' | cut -d'=' -f 2 )
type=$(echo $line | grep -Eo 'type="[A-Za-z_0-9]+"' | cut -d'=' -f 2 )
length=$(echo $line | grep -Eo 'length="[A-Za-z_0-9]+"' | cut -d'=' -f 2 )
column_name=$(echo $line | grep -Eo 'column="[A-Za-z_0-9]+"' | cut -d'=' -f 2 )
requirement=$(echo $line | grep -Eo 'requirement="[A-Za-z_0-9]+"' | cut -d'=' -f 2 )
domain_cd=$(echo $line | grep -Eo 'domain="[\|A-Za-z_0-9]+"' | cut -d'=' -f 2 )
echo "$name~$type~$length~$column_name~$requirement~$domain_cd" >> column_file_mapping.txt
done
