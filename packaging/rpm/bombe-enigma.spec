Name:           bombe-enigma
Version:        1.0.1
Release:        1%{?dist}
Summary:        Enigma and the Turing-Welchman bombe that broke it
License:        MIT
URL:            https://github.com/glime32/bombe-enigma
Source0:        %{url}/releases/download/v%{version}/%{name}-%{version}.tar.gz
BuildArch:      noarch

BuildRequires:  python3-devel
BuildRequires:  pyproject-rpm-macros
BuildRequires:  python3-numpy

%description
An Enigma machine and the Turing-Welchman bombe, in Python with numpy. From a
guessed word, it finds the rotors, rings and plugboard of a message.

%prep
%autosetup

%generate_buildrequires
%pyproject_buildrequires

%build
%pyproject_wheel

%install
%pyproject_install
%pyproject_save_files bombe_enigma

%check
%{python3} tests.py

%files -f %{pyproject_files}
%license LICENSE
%doc README.md
%{_bindir}/bombe-enigma

%changelog
* Sat Jan 02 2027 glime32 <205535516+glime32@users.noreply.github.com> - 1.0.1-1
- First package
