# GoBuster Help Scripts

This is a collection of help scripts for Go Buster.

## Installation

```bash
mkdir -p ~/Security
cd ~/Security
git clone https://github.com/danielmiessler/SecLists.git
chmod +x *.sh
```

## DNS Scan

```bash
./dns.sh domain.com
```
Used to find subdomains of a domain.

### Example
```bash
./dns.sh example.com
```

## Directory Scan

```bash
./dir.sh https://url.com <block_errors> <method> <tipe_of_file> <block_status> <length>
```

### Explaination:
- block_errors: true or false, if true, it will block errors on the output.
- method: GET or POST, if GET, it will use GET method, if POST, it will use POST method.
- tipe_of_file: api, digits, web, wordpress, laravel, all, joomla, if all, it will use all the files.
- block_status: 200, 201, 202, 203, 204, 205, 206, 300, 301, 302, 303, 304, 305, 306, 307, 401, 402, if NULL, it will use all the status codes.
- length: NULL or 8989, 98989, if NULL, it will use all the length.

### Example
```bash
./dir.sh https://url.com true GET all NULL
```

## Licence GPL-3+

These programs are free softwares: you can redistribute them and/or modify them under the terms of the GNU General Public License as published by the Free Software Foundation, either version 3 of the License, or (at your option) any later version.

These programs are distributed in the hope that they will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.

You should have received a copy of the GNU General Public License along with these programs. If not, see <https://www.gnu.org/licenses/>.